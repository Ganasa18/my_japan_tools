import 'dart:io';
import 'package:auto_route/auto_route.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/domain/models/ruby_segment.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/domain/repositories/ai/ai_repository.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/core/services/furigana_cache.dart';
import 'package:my_japan_tools/core/services/furigana_service.dart';
import 'package:my_japan_tools/core/services/furigana_store.dart';
import 'package:my_japan_tools/core/utils/subtitle_parser.dart';
import 'widgets/video_subtitle_source_widgets.dart';

@RoutePage()
class VideoSubtitleSourceScreen extends StatefulWidget {
  final String? videoPath;

  const VideoSubtitleSourceScreen({super.key, this.videoPath});

  @override
  State<VideoSubtitleSourceScreen> createState() =>
      _VideoSubtitleSourceScreenState();
}

class _VideoSubtitleSourceScreenState extends State<VideoSubtitleSourceScreen> {
  String _selectedSource = 'manual';
  bool _isProcessing = false;
  String _processingLabel = '';
  double _analysisProgress = 0;
  String _sourceLang = 'Indonesian';
  String _targetLang = 'Japanese';
  String? _pickedContent;
  String? _pickedFileName;

  static final _kanjiRegex = RegExp(r'[一-龯㐀-䶿]');

  Future<void> _preAnalyzeSubtitles(String content) async {
    FuriganaCache.clear();
    await Future.delayed(Duration.zero);

    // Check persistent disk cache first — skip Kuromoji entirely if hit
    final hash = FuriganaStore.hashOf(content);
    final persisted = await FuriganaStore.loadCache(hash);
    if (persisted != null && persisted.isNotEmpty) {
      FuriganaCache.loadAll(persisted);
      debugPrint('[FURIGANA] Loaded from disk cache: ${persisted.length} entries (hash=$hash)');
      return;
    }

    final allTexts = SubtitleParser.parse(content).map((c) => c.text).toSet().toList();
    if (allTexts.isEmpty) {
      debugPrint('[FURIGANA] No subtitle texts found, skipping analysis.');
      return;
    }

    // Cache texts without kanji immediately — no Kuromoji call needed
    for (final t in allTexts) {
      if (!_kanjiRegex.hasMatch(t)) {
        FuriganaCache.set(t, [RubySegment(surface: t)]);
      }
    }

    final kanjiTexts = allTexts.where((t) => _kanjiRegex.hasMatch(t)).toList();
    final skipped = allTexts.length - kanjiTexts.length;

    debugPrint('[FURIGANA] START pre-analysis');
    debugPrint('[FURIGANA]   total unique texts : ${allTexts.length}');
    debugPrint('[FURIGANA]   with kanji (Kuromoji) : ${kanjiTexts.length}');
    debugPrint('[FURIGANA]   no kanji (pre-cached) : $skipped');

    if (kanjiTexts.isEmpty) {
      debugPrint('[FURIGANA] No kanji texts — skipping Kuromoji init.');
      return;
    }

    if (!FuriganaService.isReady) {
      setState(() {
        _processingLabel = 'Initializing Japanese dictionary...';
        _analysisProgress = 0;
      });
      debugPrint('[FURIGANA] Initializing Kuromoji tokenizer...');
      final initSw = Stopwatch()..start();
      await FuriganaService.init();
      initSw.stop();
      debugPrint('[FURIGANA] Kuromoji ready in ${initSw.elapsedMilliseconds}ms');
    }

    final totalSw = Stopwatch()..start();
    int successCount = 0;
    int errorCount = 0;

    try {
      for (int i = 0; i < kanjiTexts.length; i++) {
        if (!mounted) return;

        final text = kanjiTexts[i];
        final preview = text.length > 40 ? '${text.substring(0, 40)}…' : text;

        if (!FuriganaCache.has(text)) {
          final sw = Stopwatch()..start();
          try {
            final segs = await FuriganaService.analyze(text);
            sw.stop();
            FuriganaCache.set(text, segs);
            successCount++;
            debugPrint(
              '[FURIGANA] [${i + 1}/${kanjiTexts.length}] '
              '${sw.elapsedMilliseconds}ms | len=${text.length} | "$preview"',
            );
          } catch (e) {
            sw.stop();
            errorCount++;
            final isOom = e.toString().toLowerCase().contains('memory');
            final tag = isOom ? 'OOM' : 'ERR';
            debugPrint(
              '[FURIGANA] [$tag] [${i + 1}/${kanjiTexts.length}] '
              'len=${text.length} | "$preview" | $e',
            );
            FuriganaCache.set(text, [RubySegment(surface: text)]);
            if (isOom) {
              // Give JVM extra time to recover after OOM before continuing
              debugPrint('[FURIGANA] OOM detected — waiting 1s before continuing...');
              await Future.delayed(const Duration(milliseconds: 1000));
            }
          }
        } else {
          debugPrint('[FURIGANA] [${i + 1}/${kanjiTexts.length}] CACHED "$preview"');
        }

        // Yield after every text so the JVM GC can reclaim token objects
        await Future.delayed(const Duration(milliseconds: 80));

        if (mounted) {
          setState(() {
            _analysisProgress = (i + 1) / kanjiTexts.length;
            _processingLabel = 'Analyzing text: ${i + 1}/${kanjiTexts.length}';
          });
        }

        // Every 15 texts: dispose tokenizer so JVM can fully GC all accumulated
        // token objects, then reinit. Prevents OOM from heap fragmentation.
        if ((i + 1) % 15 == 0 && i < kanjiTexts.length - 1) {
          debugPrint('[FURIGANA] GC pause at ${i + 1} — disposing tokenizer for GC...');
          FuriganaService.dispose();
          if (mounted) setState(() => _processingLabel = 'Refreshing dictionary...');
          await Future.delayed(const Duration(milliseconds: 2000));
          debugPrint('[FURIGANA] Reinitializing tokenizer...');
          await FuriganaService.init();
          debugPrint('[FURIGANA] Tokenizer ready, continuing...');
        }
      }
    } catch (e) {
      debugPrint('[FURIGANA] FATAL loop error: $e');
    } finally {
      totalSw.stop();
      debugPrint('[FURIGANA] DONE in ${totalSw.elapsedMilliseconds}ms');
      debugPrint('[FURIGANA]   success : $successCount');
      debugPrint('[FURIGANA]   errors  : $errorCount');
      debugPrint('[FURIGANA]   cache size : ${FuriganaCache.size} entries');
      // Persist to disk so next open skips Kuromoji
      await FuriganaStore.saveCache(hash, FuriganaCache.entries);
      debugPrint('[FURIGANA] Disposing tokenizer — freeing JVM heap...');
      FuriganaService.dispose();
    }
  }

  Future<void> _handleAction() async {
    final aiRepo = inject<AIRepository>();

    if (_selectedSource == 'manual') {
      if (_pickedContent == null) {
        final result = await FilePicker.platform.pickFiles(
          type: FileType.custom,
          allowedExtensions: ['srt', 'ass', 'vtt'],
        );
        if (result != null && result.files.single.path != null) {
          final file = File(result.files.single.path!);
          final content = await file.readAsString();
          setState(() {
            _pickedContent = content;
            _pickedFileName = result.files.single.name;
          });
        }
      } else {
        setState(() {
          _isProcessing = true;
          _processingLabel = _sourceLang == 'Japanese'
              ? 'Preparing furigana...'
              : 'Translating...';
        });
        await Future.delayed(const Duration(milliseconds: 50));
        try {
          if (_sourceLang == 'Japanese') {
            await _preAnalyzeSubtitles(_pickedContent!);
            if (mounted) {
              await FuriganaStore.markProcessed(widget.videoPath ?? '');
              if (!mounted) return;
              context.router.push(
                VideoPlayerRoute(
                  videoPath: widget.videoPath,
                  subtitleContent: _pickedContent,
                ),
              );
            }
          } else {
            final cues = SubtitleParser.parse(_pickedContent!);
            final uniqueLines = cues.map((c) => c.text).toSet().toList();
            final translations = await aiRepo.translateSubtitles(
              lines: uniqueLines,
              sourceLanguage: _sourceLang,
              targetLanguage: _targetLang,
              sourceLevel: 'N5',
            );
            if (mounted) {
              if (_targetLang == 'Japanese') {
                final translatedContent = cues
                    .map((c) {
                      final trans = translations[c.text] ?? c.text;
                      return 'Dialogue: 0,${_formatDuration(c.start)},${_formatDuration(c.end)},Default,,0,0,0,,$trans';
                    })
                    .join('\n');
                final fullContent =
                    '[Events]\nFormat: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text\n$translatedContent';
                setState(() => _processingLabel = 'Preparing furigana...');
                await _preAnalyzeSubtitles(fullContent);
                if (mounted) {
                  await FuriganaStore.markProcessed(widget.videoPath ?? '');
                  if (!mounted) return;
                  context.router.push(
                    VideoPlayerRoute(
                      videoPath: widget.videoPath,
                      subtitleContent: fullContent,
                    ),
                  );
                }
              } else {
                context.router.push(
                  VideoPlayerRoute(
                    videoPath: widget.videoPath,
                    subtitleContent: _pickedContent,
                    translations: translations,
                  ),
                );
              }
            }
          }
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Error: $e')));
          }
        } finally {
          if (mounted) setState(() => _isProcessing = false);
        }
      }
    } else if (_selectedSource == 'whisper') {
      setState(() => _isProcessing = true);
      await Future.delayed(const Duration(seconds: 3));
      if (mounted) {
        context.router.push(VideoPlayerRoute(videoPath: widget.videoPath));
        setState(() => _isProcessing = false);
      }
    }
  }

  Future<void> _skipTranslation() async {
    if (_pickedContent == null) return;
    setState(() {
      _isProcessing = true;
      _processingLabel = 'Preparing furigana...';
    });
    try {
      await _preAnalyzeSubtitles(_pickedContent!);
      if (mounted) {
        await FuriganaStore.markProcessed(widget.videoPath ?? '');
        if (!mounted) return;
        context.router.push(
          VideoPlayerRoute(
            videoPath: widget.videoPath,
            subtitleContent: _pickedContent,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitCentis(int n) => (n / 10).floor().toString().padLeft(2, "0");
    return "${twoDigits(d.inHours)}:${twoDigits(d.inMinutes.remainder(60))}:${twoDigits(d.inSeconds.remainder(60))}.${twoDigitCentis(d.inMicroseconds.remainder(1000000) ~/ 1000)}";
  }

  @override
  Widget build(BuildContext context) {
    String primaryButtonText = 'Pick .srt file';
    if (_selectedSource == 'manual' && _pickedContent != null) {
      primaryButtonText =
          _sourceLang == 'Japanese' ? 'Start Video' : 'Translate & Start';
    }
    if (_selectedSource == 'whisper') primaryButtonText = 'Start AI transcription';

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            VideoHeaderCard(
              videoPath: widget.videoPath,
              pickedFileName: _pickedFileName,
              onClearPickedFile: () => setState(() {
                _pickedContent = null;
                _pickedFileName = null;
              }),
            ),
            SizedBox(height: 24.h),
            _buildSectionTitle('How to caption this video'),
            SizedBox(height: 20.h),
            SourceOptionCard(
              id: 'manual',
              icon: Icons.upload_file_rounded,
              tint: AppColors.blue,
              title: 'Import .srt file',
              recommend: 'MANUAL',
              desc: 'Already have Japanese subtitles? Drop the file in.',
              meta: const ['kitsunekko.net', '.srt / .vtt', 'Instant'],
              isSelected: _selectedSource == 'manual',
              onTap: () => setState(() => _selectedSource = 'manual'),
              extra: _pickedContent != null
                  ? LanguageSelector(
                      sourceLang: _sourceLang,
                      targetLang: _targetLang,
                      onSourceLangChanged: (val) => setState(() => _sourceLang = val),
                      onTargetLangChanged: (val) => setState(() => _targetLang = val),
                    )
                  : null,
            ),
            SizedBox(height: 20.h),
            SourceOptionCard(
              id: 'whisper',
              icon: Icons.auto_awesome_rounded,
              tint: AppColors.lavender,
              title: 'AI transcription (Groq Whisper)',
              recommend: 'RECOMMENDED',
              desc:
                  'Extract audio → Groq Whisper Large-v3 → timestamped JP with furigana.',
              meta: const ['~30s for 24min video', 'Free tier', 'Best quality'],
              isSelected: _selectedSource == 'whisper',
              onTap: () => setState(() => _selectedSource = 'whisper'),
            ),
            if (_isProcessing)
              WhisperProgressOverlay(
                processingLabel: _processingLabel,
                analysisProgress: _analysisProgress,
                targetLang: _targetLang,
              ),
            SizedBox(height: 24.h),
            PrimaryActionButton(
              text: primaryButtonText,
              isProcessing: _isProcessing,
              onTap: _handleAction,
              showSkipButton: _pickedContent != null,
              onSkipTranslation: _skipTranslation,
              analysisProgress: _analysisProgress,
              processingLabel: _processingLabel,
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.bg,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios_new_rounded,
          color: AppColors.text,
          size: 20,
        ),
        onPressed: () => context.router.back(),
      ),
      titleSpacing: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'GET SUBTITLES',
            style: TextStyle(
              fontSize: 32.sp,
              color: AppColors.textDim,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
          Text(
            'Subtitle source',
            style: TextStyle(
              fontSize: 24.sp,
              color: AppColors.text,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 26.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.text,
      ),
    );
  }
}

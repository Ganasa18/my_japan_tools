import 'dart:io';
import 'dart:async';
import 'package:flutter/services.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/domain/models/subtitle_cue.dart';
import 'package:my_japan_tools/domain/models/ruby_segment.dart';
import 'package:my_japan_tools/core/utils/subtitle_parser.dart';
import 'package:my_japan_tools/core/services/furigana_cache.dart';
import 'package:my_japan_tools/presentation/video_learning/widgets/video_player_controls.dart';
import 'package:my_japan_tools/presentation/video_learning/widgets/active_cue_panel.dart';
import 'package:my_japan_tools/presentation/video_learning/widgets/transcript_list.dart';

@RoutePage()
class VideoPlayerScreen extends StatefulWidget {
  final String? videoPath;
  final String? subtitleContent;
  final Map<String, String>? translations;

  const VideoPlayerScreen({
    super.key,
    this.videoPath,
    this.subtitleContent,
    this.translations,
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen>
    with TickerProviderStateMixin {
  late VideoPlayerController _videoController;
  ChewieController? _chewieController;
  List<SubtitleCue> _cues = [];
  bool _showFurigana = true;
  bool _showSubtitles = true;
  bool _isFullscreen = false;
  bool _showControls = true;
  Timer? _hideTimer;
  int _currentCueIndex = -1;
  List<RubySegment> _currentSegments = [];

  // Auto-scroll for transcript
  final ScrollController _transcriptScroll = ScrollController();
  static const double _lineItemHeight = 72.0;

  // Premium UI state
  RubySegment? _selectedSegment;
  double _playbackSpeed = 1.0;
  AnimationController? _pulseController;

  @override
  void initState() {
    super.initState();
    _parseSubtitles();
    _initializePlayer();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
  }

  void _parseSubtitles() {
    if (widget.subtitleContent != null) {
      _cues = SubtitleParser.parse(widget.subtitleContent!);
    }
  }

  void _initializePlayer() {
    final file = widget.videoPath != null ? File(widget.videoPath!) : null;
    _videoController = (file != null && file.existsSync())
        ? VideoPlayerController.file(file)
        : VideoPlayerController.networkUrl(
            Uri.parse(
              'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
            ),
          );

    _videoController.initialize().then((_) {
      _chewieController = ChewieController(
        videoPlayerController: _videoController,
        autoPlay: true,
        looping: false,
        showControls: false,
        aspectRatio: _videoController.value.aspectRatio,
      );
      _videoController.addListener(_onVideoProgress);
      if (mounted) setState(() {});
    });
  }

  void _onVideoProgress() {
    final currentPos = _videoController.value.position;
    final index = _cues.indexWhere(
      (c) => currentPos >= c.start && currentPos <= c.end,
    );
    if (index != _currentCueIndex) {
      if (mounted) {
        setState(() {
          _currentCueIndex = index;
          if (index != -1) {
            // Cache was populated by VideoSubtitleSourceScreen before navigation
            _currentSegments =
                FuriganaCache.get(_cues[index].text) ??
                [RubySegment(surface: _cues[index].text)];
            _scrollToActive(index);
          }
        });
      }
    }
  }

  void _scrollToActive(int index) {
    if (!_transcriptScroll.hasClients) return;
    final target = (index * _lineItemHeight) - 80;
    _transcriptScroll.animateTo(
      target.clamp(0.0, _transcriptScroll.position.maxScrollExtent),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _videoController.removeListener(_onVideoProgress);
    _videoController.dispose();
    _chewieController?.dispose();
    _transcriptScroll.dispose();
    _pulseController?.dispose();
    super.dispose();
  }

  void _startHideTimer() {
    _hideTimer?.cancel();
    if (_isFullscreen) {
      _hideTimer = Timer(const Duration(seconds: 3), () {
        if (mounted && _videoController.value.isPlaying) {
          setState(() => _showControls = false);
        }
      });
    }
  }

  void _onPlayerTapped() {
    if (!_isFullscreen) return;
    setState(() {
      _showControls = !_showControls;
    });
    if (_showControls) {
      _startHideTimer();
    } else {
      _hideTimer?.cancel();
    }
  }

  void _toggleFullscreen() {
    setState(() {
      _isFullscreen = !_isFullscreen;
      _showControls = true;
    });
    if (_isFullscreen) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
      _startHideTimer();
    } else {
      _hideTimer?.cancel();
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            if (_isFullscreen)
              Expanded(child: _buildPlayerArea())
            else
              _buildPlayerArea(),
            if (!_isFullscreen)
              Expanded(
                child: Container(
                  color: AppColors.bg,
                  child: Column(
                    children: [
                      ActiveCuePanel(
                        segments: _currentSegments,
                        translation: _currentCueIndex == -1
                            ? null
                            : widget.translations?[_cues[_currentCueIndex]
                                  .text],
                        timeStr: _formatDuration(
                          _videoController.value.position,
                        ),
                        showFurigana: _showFurigana,
                        selectedSegment: _selectedSegment,
                        pulseAnimation:
                            _pulseController ??
                            const AlwaysStoppedAnimation(1.0),
                        onSegmentTap: (s) =>
                            setState(() => _selectedSegment = s),
                      ),
                      Expanded(
                        child: TranscriptList(
                          cues: _cues,
                          currentCueIndex: _currentCueIndex,
                          translations: widget.translations,
                          scrollController: _transcriptScroll,
                          onCueTap: (cue) {
                            _videoController.seekTo(cue.start);
                            _videoController.play();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayerArea() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = _isFullscreen
            ? constraints.maxHeight
            : width * (10 / 16);
        return Container(
          width: width,
          height: height,
          color: Colors.black,
          child: GestureDetector(
            onTap: _onPlayerTapped,
            behavior: HitTestBehavior.opaque,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (_chewieController != null)
                  Chewie(controller: _chewieController!)
                else
                  _buildLoader(),

                if (_isFullscreen &&
                    _currentSegments.isNotEmpty &&
                    _showSubtitles)
                  _buildSubtitleOverlay(),

                if (_chewieController != null)
                  AnimatedOpacity(
                    opacity: (_showControls || !_isFullscreen) ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: IgnorePointer(
                      ignoring: !(_showControls || !_isFullscreen),
                      child: Listener(
                        onPointerDown: (_) => _startHideTimer(),
                        child: VideoPlayerControls(
                          controller: _videoController,
                          title: 'Video Player',
                          subtitle: 'subtitle',
                          showFurigana: _showFurigana,
                          showSubtitles: _showSubtitles,
                          isFullscreen: _isFullscreen,
                          playbackSpeed: _playbackSpeed,
                          onBack: () {
                            if (_isFullscreen) {
                              _toggleFullscreen();
                            } else {
                              context.router.back();
                            }
                          },
                          onToggleFurigana: () {
                            setState(() => _showFurigana = !_showFurigana);
                            _startHideTimer();
                          },
                          onToggleSubtitles: () {
                            setState(() => _showSubtitles = !_showSubtitles);
                            _startHideTimer();
                          },
                          onToggleFullscreen: _toggleFullscreen,
                          onSpeedChange: (speed) {
                            setState(() => _playbackSpeed = speed);
                            _videoController.setPlaybackSpeed(speed);
                            _startHideTimer();
                          },
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSubtitleOverlay() {
    return Positioned(
      bottom: 80.h,
      left: 20.w,
      right: 20.w,
      child: Center(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Wrap(
            spacing: 2,
            runSpacing: 4,
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.end,
            children: _currentSegments.map((s) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_showFurigana && s.reading != null)
                    Text(
                      s.reading!,
                      style: TextStyle(
                        fontSize: _isFullscreen ? 18.sp : 14.sp,
                        color: AppColors.lavender,
                        height: 1,
                        shadows: const [
                          Shadow(color: Colors.black, blurRadius: 2),
                        ],
                      ),
                    ),
                  Text(
                    s.surface,
                    style: TextStyle(
                      fontSize: _isFullscreen ? 28.sp : 22.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      shadows: const [
                        Shadow(color: Colors.black, blurRadius: 2),
                      ],
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildLoader() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.coral.withValues(alpha: 0.2),
            AppColors.drawPad,
            Colors.black,
          ],
        ),
      ),
      child: Center(
        child: Text(
          '食',
          style: TextStyle(
            fontFamily: 'serif',
            fontSize: 140.sp,
            color: Colors.white.withValues(alpha: 0.05),
          ),
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    final mins = d.inMinutes;
    final secs = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }
}

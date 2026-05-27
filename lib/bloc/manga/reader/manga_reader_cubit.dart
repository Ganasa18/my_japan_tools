import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/domain/repositories/manga/manga_repository.dart';
import 'package:my_japan_tools/domain/repositories/ai/ai_repository.dart';
import 'package:my_japan_tools/domain/models/manga/manga_bubble.dart';
import 'package:my_japan_tools/bloc/manga/reader/manga_reader_state.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class MangaReaderCubit extends Cubit<MangaReaderState> {
  final MangaRepository _mangaRepository;
  final AIRepository _aiRepository;

  final Map<int, Size> _imageSizes = {};
  String _chapterId = '';

  MangaReaderCubit(this._mangaRepository, this._aiRepository)
      : super(const MangaReaderState());

  Size? getImageSize(int pageIndex) => _imageSizes[pageIndex];

  Future<void> loadChapter(String chapterId) async {
    _chapterId = chapterId;
    emit(state.copyWith(isLoading: true, errorMessage: null, pageUrls: [], pageBubbles: {}));
    _imageSizes.clear();
    try {
      // Check for previously downloaded files first
      final dir = await getApplicationDocumentsDirectory();
      final chapterDir = Directory(p.join(dir.path, 'manga', chapterId));
      if (await chapterDir.exists()) {
        final files = chapterDir
            .listSync()
            .whereType<File>()
            .where((f) {
              final ext = p.extension(f.path).toLowerCase();
              return ext == '.jpg' || ext == '.png' || ext == '.webp';
            })
            .toList()
          ..sort((a, b) => p.basename(a.path).compareTo(p.basename(b.path)));
        if (files.isNotEmpty) {
          final urls = files.map((f) => f.path).toList();
          final cached = await _mangaRepository.loadCachedBubblesForChapter(
            chapterId,
            _imageSizes,
          );
          emit(state.copyWith(
            isLoading: false,
            pageUrls: urls,
            currentPageIndex: 0,
            pageBubbles: cached,
          ));
          return;
        }
      }

      // Fall back to online
      final urls = await _mangaRepository.getPageUrls(chapterId);
      if (urls.isEmpty) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: 'Chapter ini tidak tersedia di MangaDex.\n'
              'Kemungkinan di-host di platform eksternal (MangaPlus, Pixiv, dll).\n'
              'Coba pilih chapter lain.',
        ));
        return;
      }
      final cached = await _mangaRepository.loadCachedBubblesForChapter(
        chapterId,
        _imageSizes,
      );
      emit(state.copyWith(
        isLoading: false,
        pageUrls: urls,
        currentPageIndex: 0,
        pageBubbles: cached,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  void changePage(int index) {
    emit(state.copyWith(currentPageIndex: index));
  }

  Future<void> performOcrOnCurrentPage() async {
    if (state.pageUrls.isEmpty) return;

    final pageIndex = state.currentPageIndex;
    if (state.pageBubbles.containsKey(pageIndex)) return;

    emit(state.copyWith(isOcrProcessing: true));
    try {
      final url = state.pageUrls[pageIndex];
      final bool isLocal = !url.startsWith('http://') && !url.startsWith('https://');

      final File ocrFile;
      if (isLocal) {
        ocrFile = File(url);
      } else {
        final response = await http.get(Uri.parse(url));
        final tempDir = await getTemporaryDirectory();
        ocrFile = File(p.join(tempDir.path, 'ocr_temp_$pageIndex.jpg'));
        await ocrFile.writeAsBytes(response.bodyBytes);
      }

      // Decode image to get original pixel dimensions for overlay scaling
      final bytes = await ocrFile.readAsBytes();
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      final imgSize = Size(
        frame.image.width.toDouble(),
        frame.image.height.toDouble(),
      );
      _imageSizes[pageIndex] = imgSize;
      frame.image.dispose();

      final bubbles = await _mangaRepository.recognizePage(ocrFile);

      final updatedBubbles = Map<int, List<MangaBubble>>.from(state.pageBubbles);
      updatedBubbles[pageIndex] = bubbles;

      // Persist to SQLite so results survive restart
      await _mangaRepository.saveBubbleCache(_chapterId, pageIndex, bubbles, imgSize);

      emit(state.copyWith(isOcrProcessing: false, pageBubbles: updatedBubbles));
    } catch (e) {
      emit(state.copyWith(isOcrProcessing: false, errorMessage: 'OCR failed: $e'));
    }
  }

  Future<void> analyzeBubble(MangaBubble bubble, {String? mangaTitle}) async {
    if (state.isTranslating) return;
    if (bubble.isCached) return;
    emit(state.copyWith(isTranslating: true));
    try {
      final analysis = await _aiRepository.analyzeMangaBubble(
        bubble.rawText,
        mangaTitle: mangaTitle,
      );
      final pageIndex = state.currentPageIndex;
      final updatedBubbles = Map<int, List<MangaBubble>>.from(state.pageBubbles);
      if (updatedBubbles[pageIndex] != null) {
        updatedBubbles[pageIndex] = updatedBubbles[pageIndex]!.map((b) {
          if (b.rawText == bubble.rawText) {
            return b.copyWith(
              romaji: analysis.romaji,
              translation: analysis.translation,
              contextNote: analysis.contextNote,
              furigana: analysis.furigana,
              isCached: true,
            );
          }
          return b;
        }).toList();
      }
      emit(state.copyWith(isTranslating: false, pageBubbles: updatedBubbles));

      // Persist updated bubbles (with AI translation) to SQLite
      final updatedList = updatedBubbles[pageIndex];
      if (updatedList != null) {
        final imgSize = _imageSizes[pageIndex] ?? Size.zero;
        await _mangaRepository.saveBubbleCache(_chapterId, pageIndex, updatedList, imgSize);
      }
    } catch (_) {
      emit(state.copyWith(isTranslating: false));
    }
  }
}

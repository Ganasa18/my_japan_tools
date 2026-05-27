import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/domain/models/manga/manga_bubble.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

import 'package:my_japan_tools/presentation/manga/widgets/bubble_overlay.dart';
import 'package:my_japan_tools/presentation/manga/widgets/manga_translation_popup.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/bloc/manga/reader/manga_reader_cubit.dart';
import 'package:my_japan_tools/bloc/manga/reader/manga_reader_state.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'dart:io';
import 'package:photo_view/photo_view.dart';

@RoutePage()
class MangaReaderScreen extends StatefulWidget {
  final String chapterId;
  const MangaReaderScreen({super.key, required this.chapterId});

  @override
  State<MangaReaderScreen> createState() => _MangaReaderScreenState();
}

class _MangaReaderScreenState extends State<MangaReaderScreen> {
  bool _showPopup = false;
  bool _showUI = true;
  MangaBubble? _selectedBubble;
  late final MangaReaderCubit _cubit;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _cubit = inject<MangaReaderCubit>();
    _cubit.loadChapter(widget.chapterId);
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onBubbleTap(MangaBubble bubble) {
    setState(() {
      _selectedBubble = bubble;
      _showPopup = true;
      _showUI = false;
    });
    if (!bubble.isCached) {
      _cubit.analyzeBubble(
        bubble,
        mangaTitle: _cubit.state.currentChapter?.title,
      );
    }
  }

  void _togglePopup() {
    setState(() {
      _showPopup = !_showPopup;
      if (_showPopup) _showUI = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: BlocBuilder<MangaReaderCubit, MangaReaderState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Scaffold(
              backgroundColor: Colors.black,
              body: Center(child: CircularProgressIndicator(color: AppColors.lavender)),
            );
          }

          if (state.errorMessage != null) {
            return Scaffold(
              backgroundColor: Colors.black,
              body: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: AppIconButton(
                        icon: Icons.arrow_back,
                        color: Colors.white,
                        onTap: () => context.router.back(),
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.error_outline, color: Colors.white38, size: 56),
                              const SizedBox(height: 20),
                              Text(
                                state.errorMessage!,
                                style: const TextStyle(color: Colors.white70, height: 1.6),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return Scaffold(
            backgroundColor: Colors.black,
            body: Stack(
              children: [
                PageView.builder(
                  controller: _pageController,
                  reverse: true,
                  physics: const ClampingScrollPhysics(),
                  onPageChanged: (index) => _cubit.changePage(index),
                  itemCount: state.pageUrls.length,
                  itemBuilder: (context, index) {
                    return PhotoView(
                      imageProvider: _imageProvider(state.pageUrls[index]),
                      initialScale: PhotoViewComputedScale.contained,
                      minScale: PhotoViewComputedScale.contained * 0.9,
                      maxScale: PhotoViewComputedScale.covered * 3,
                      backgroundDecoration: const BoxDecoration(color: Colors.black),
                      onTapUp: (ctx, details, value) {
                        setState(() => _showUI = !_showUI);
                      },
                    );
                  },
                ),

                AnimatedPositioned(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutCubic,
                  top: _showUI ? 0 : -120,
                  left: 0, right: 0,
                  child: _buildTopBar(state),
                ),

                AnimatedPositioned(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutCubic,
                  bottom: _showUI ? 0 : -140,
                  left: 0, right: 0,
                  child: _buildBottomBar(state),
                ),

                // OCR bubble overlay for the current page
                if (state.pageBubbles[state.currentPageIndex]?.isNotEmpty ?? false)
                  BubbleOverlay(
                    bubbles: state.pageBubbles[state.currentPageIndex]!,
                    imageSize: _cubit.getImageSize(state.currentPageIndex),
                    onTap: _onBubbleTap,
                  ),

                if (_showPopup)
                  GestureDetector(
                    onTap: _togglePopup,
                    child: Container(
                      color: Colors.black45,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: GestureDetector(
                          onTap: () {},
                          child: MangaTranslationPopup(
                            bubble: _selectedBubble == null
                                ? null
                                : state.pageBubbles[state.currentPageIndex]
                                        ?.firstWhere(
                                          (b) => b.rawText == _selectedBubble!.rawText,
                                          orElse: () => _selectedBubble!,
                                        ) ??
                                    _selectedBubble,
                            isTranslating: state.isTranslating,
                            pageIndex: state.currentPageIndex,
                          ),
                        ),
                      ),
                    ),
                  ),
                
                if (state.isOcrProcessing)
                  const Positioned(
                    top: 100,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Card(
                        color: Colors.black54,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                              ),
                              SizedBox(width: 12),
                              Text('Processing OCR...', style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTopBar(MangaReaderState state) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, MediaQuery.of(context).padding.top + 12, 16.w, 16.h),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black87, Colors.transparent],
        ),
      ),
      child: Row(
        children: [
          AppIconButton(icon: Icons.arrow_back, color: Colors.white, onTap: () => context.router.back()),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(state.currentChapter?.title ?? 'Reading...', style: Style().jp(fontSize: 44.sp, fontWeight: FontWeight.w700, color: Colors.white)),
                Text('Chapter ${state.currentChapter?.chapterNumber ?? ""}', style: Style().latin(fontSize: 32.sp, color: Colors.white70)),
              ],
            ),
          ),
          AppIconButton(icon: Icons.auto_awesome, color: AppColors.lavender, onTap: _togglePopup),
          SizedBox(width: 8.w),
          AppIconButton(icon: Icons.more_vert, color: Colors.white, onTap: () {}),
        ],
      ),
    );
  }

  Widget _buildBottomBar(MangaReaderState state) {
    final currentPage = state.currentPageIndex + 1;
    final totalPages = state.pageUrls.length;
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, MediaQuery.of(context).padding.bottom + 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [Colors.black87, Colors.transparent],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text('$currentPage', style: TextStyle(fontFamily: 'monospace', fontSize: 32.sp, color: Colors.white, fontWeight: FontWeight.w700)),
              Expanded(
                child: SliderTheme(
                  data: const SliderThemeData(
                    trackHeight: 4,
                    thumbShape: RoundSliderThumbShape(enabledThumbRadius: 6),
                    overlayShape: RoundSliderOverlayShape(overlayRadius: 12),
                    activeTrackColor: AppColors.coral,
                    inactiveTrackColor: Colors.white24,
                    thumbColor: Colors.white,
                  ),
                  child: Slider(
                    value: currentPage.toDouble(),
                    min: 1,
                    max: totalPages > 0 ? totalPages.toDouble() : 1,
                    onChanged: (v) {
                      _pageController.jumpToPage(v.toInt() - 1);
                      _cubit.changePage(v.toInt() - 1);
                    },
                  ),
                ),
              ),
              Text('$totalPages', style: TextStyle(fontFamily: 'monospace', fontSize: 32.sp, color: Colors.white70)),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildControlBtn(Icons.grid_view, 'Layout', onTap: () {}),
              _buildControlBtn(Icons.translate, 'Translate', onTap: () {}),
              _buildControlBtn(Icons.psychology, 'Smart OCR', onTap: () {
                _cubit.performOcrOnCurrentPage();
              }),
              _buildControlBtn(Icons.settings, 'Settings', onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }

  ImageProvider _imageProvider(String url) {
    if (url.startsWith('http://') || url.startsWith('https://')) {
      return NetworkImage(url);
    }
    return FileImage(File(url));
  }

  Widget _buildControlBtn(IconData icon, String label, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, size: 52.sp, color: Colors.white),
          SizedBox(height: 4.h),
          Text(label, style: Style().latin(fontSize: 28.sp, color: Colors.white70, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

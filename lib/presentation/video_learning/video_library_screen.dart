import 'dart:convert';
import 'dart:io';
import 'package:auto_route/auto_route.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:animate_do/animate_do.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/presentation/video_learning/models/local_video_file.dart';
import 'package:my_japan_tools/presentation/video_learning/models/youtube_video_item.dart';
import 'package:my_japan_tools/presentation/video_learning/widgets/local_library_tab.dart';
import 'package:my_japan_tools/presentation/video_learning/widgets/youtube_library_tab.dart';
import 'package:my_japan_tools/presentation/video_learning/widgets/youtube_add_sheet.dart';
import 'package:my_japan_tools/presentation/video_learning/youtube_player_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:my_japan_tools/core/services/furigana_store.dart';

@RoutePage()
class VideoLibraryScreen extends StatefulWidget {
  const VideoLibraryScreen({super.key});

  @override
  State<VideoLibraryScreen> createState() => _VideoLibraryScreenState();
}

class _VideoLibraryScreenState extends State<VideoLibraryScreen>
    with TickerProviderStateMixin {
  final List<LocalVideoFile> _localVideos = [];
  final List<YoutubeVideoItem> _ytVideos = [];
  bool _isLoading = false;
  late TabController _tabCtrl;

  static const _ytPrefKey = 'yt_videos_v1';

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
    _tabCtrl.addListener(() {
      if (!_tabCtrl.indexIsChanging && mounted) setState(() {});
    });
    _loadYoutubeVideos();
    FuriganaStore.ensureLoaded().then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  // ── Persistence ─────────────────────────────────────────────────────────────

  Future<void> _loadYoutubeVideos() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_ytPrefKey) ?? [];
    if (mounted) {
      setState(() {
        _ytVideos.addAll(
          list
              .map((s) => YoutubeVideoItem.fromJson(jsonDecode(s) as Map<String, dynamic>))
              .where((v) => v.isDownloaded),
        );
      });
    }
  }

  Future<void> _saveYoutubeVideos() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _ytPrefKey,
      _ytVideos.map((v) => jsonEncode(v.toJson())).toList(),
    );
  }

  // ── Local video actions ──────────────────────────────────────────────────────

  Future<void> _pickLocalVideo() async {
    setState(() => _isLoading = true);
    try {
      final result = await FilePicker.platform.pickFiles(type: FileType.video);
      if (result != null && result.files.single.path != null) {
        final video = LocalVideoFile(path: result.files.single.path!);
        if (!_localVideos.contains(video)) {
          setState(() => _localVideos.insert(0, video));
        }
        if (mounted) {
          context.router
              .push(VideoSubtitleSourceRoute(videoPath: video.path));
        }
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _openLocalVideo(LocalVideoFile video) {
    context.router.push(VideoSubtitleSourceRoute(videoPath: video.path));
  }

  void _removeLocalVideo(LocalVideoFile video) {
    setState(() => _localVideos.remove(video));
  }

  // ── YouTube actions ──────────────────────────────────────────────────────────

  void _showYoutubeSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => YoutubeAddSheet(
        onDownloaded: (item) {
          setState(() => _ytVideos.insert(0, item));
          _saveYoutubeVideos();
        },
      ),
    );
  }

  void _playYoutubeVideo(YoutubeVideoItem item) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            YoutubePlayerScreen(videoPath: item.localPath, title: item.title),
      ),
    );
  }

  void _removeYoutubeVideo(YoutubeVideoItem item) {
    setState(() => _ytVideos.remove(item));
    _saveYoutubeVideos();
    try {
      File(item.localPath).deleteSync();
    } catch (_) {}
  }

  // ── Build ────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: _buildFab(),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(80.w, 42.h, 80.w, 0),
              child: _buildHeader(),
            ),
            SizedBox(height: 16.h),
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabCtrl,
                children: [
                  LocalLibraryTab(
                    videos: _localVideos,
                    isLoading: _isLoading,
                    processedPaths: FuriganaStore.processedPaths,
                    onAdd: _pickLocalVideo,
                    onOpen: _openLocalVideo,
                    onRemove: _removeLocalVideo,
                  ),
                  YoutubeLibraryTab(
                    videos: _ytVideos,
                    processedPaths: FuriganaStore.processedPaths,
                    onAdd: _showYoutubeSheet,
                    onPlay: _playYoutubeVideo,
                    onDelete: _removeYoutubeVideo,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 80.w),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.line),
        ),
        child: TabBar(
          controller: _tabCtrl,
          indicator: BoxDecoration(
            color: AppColors.lavender.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.lavender.withValues(alpha: 0.4)),
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          labelStyle: TextStyle(
              fontSize: 28.sp, fontWeight: FontWeight.w700, color: AppColors.text),
          unselectedLabelStyle: TextStyle(
              fontSize: 28.sp, fontWeight: FontWeight.w500, color: AppColors.textDim),
          tabs: const [
            Tab(text: 'Local'),
            Tab(text: 'YouTube'),
          ],
        ),
      ),
    );
  }

  Widget _buildFab() {
    final isYoutube = _tabCtrl.index == 1;
    final fabColor = isYoutube ? Colors.red.shade700 : AppColors.lavender;
    // lavender is light → use dark text; red.shade700 is dark → use white
    final contentColor = isYoutube ? Colors.white : AppColors.bg;
    return FloatingActionButton.extended(
      onPressed: isYoutube
          ? _showYoutubeSheet
          : (_isLoading ? null : _pickLocalVideo),
      backgroundColor: fabColor,
      icon: (_isLoading && !isYoutube)
          ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                  strokeWidth: 2, color: contentColor),
            )
          : Icon(
              isYoutube
                  ? Icons.smart_display_rounded
                  : Icons.video_library_rounded,
              color: contentColor,
            ),
      label: Text(
        isYoutube
            ? 'Add from YouTube'
            : (_isLoading ? 'Loading...' : 'Add Video'),
        style: TextStyle(
          fontSize: 34.sp,
          fontWeight: FontWeight.w700,
          color: contentColor,
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return FadeInDown(
      duration: const Duration(milliseconds: 500),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'LEARN BY WATCHING',
                style: TextStyle(
                  fontSize: 36.sp,
                  color: AppColors.textDim,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                ),
              ),
              Text(
                'Videos',
                style: TextStyle(
                  fontSize: 34.sp,
                  color: AppColors.text,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.line),
            ),
            child: const Icon(Icons.search_rounded,
                color: AppColors.text, size: 20),
          ),
        ],
      ),
    );
  }
}

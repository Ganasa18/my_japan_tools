import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/presentation/video_learning/models/youtube_video_item.dart';
import 'package:my_japan_tools/presentation/video_learning/services/youtube_downloader.dart';

class YoutubeAddSheet extends StatefulWidget {
  final void Function(YoutubeVideoItem item) onDownloaded;

  const YoutubeAddSheet({super.key, required this.onDownloaded});

  @override
  State<YoutubeAddSheet> createState() => _YoutubeAddSheetState();
}

class _YoutubeAddSheetState extends State<YoutubeAddSheet> {
  final _urlCtrl = TextEditingController();

  bool _fetching = false;
  bool _downloading = false;
  double _progress = 0;
  String _progressLabel = '';
  Video? _meta;
  String? _error;
  String _quality = '360p'; // '360p', '480p', or '720p'

  @override
  void dispose() {
    _urlCtrl.dispose();
    super.dispose();
  }

  Future<void> _fetchMeta() async {
    final url = _urlCtrl.text.trim();
    if (url.isEmpty) return;

    setState(() {
      _fetching = true;
      _error = null;
      _meta = null;
    });

    final yt = YoutubeExplode();
    try {
      final video = await yt.videos.get(url);
      if (mounted) setState(() => _meta = video);
    } catch (_) {
      if (mounted) {
        setState(() => _error = 'Could not fetch video. Check the URL and try again.');
      }
    } finally {
      yt.close();
      if (mounted) setState(() => _fetching = false);
    }
  }

  Future<void> _download() async {
    if (_meta == null) return;
    setState(() {
      _downloading = true;
      _progress = 0;
      _progressLabel = '';
      _error = null;
    });

    try {
      YoutubeVideoItem item;
      if (_quality == '360p') {
        item = await YoutubeDownloader.downloadMuxed(
          meta: _meta!,
          onProgress: (p) {
            if (mounted) setState(() => _progress = p);
          },
        );
      } else {
        final maxHeight = _quality == '720p' ? 720 : 480;
        item = await YoutubeDownloader.downloadHighQuality(
          meta: _meta!,
          maxHeight: maxHeight,
          onProgress: (p, label) {
            if (mounted) setState(() { _progress = p; _progressLabel = label; });
          },
        );
      }
      if (mounted) {
        widget.onDownloaded(item);
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _error = _friendlyError(e));
      }
    } finally {
      if (mounted) setState(() => _downloading = false);
    }
  }

  String _friendlyError(Object e) {
    final msg = e.toString().toLowerCase();
    if (msg.contains('rate limit') || msg.contains('requestlimitexceeded') || msg.contains('too many')) {
      return 'YouTube membatasi request dari IP ini. Tunggu beberapa menit lalu coba lagi.';
    }
    if (msg.contains('stalled') || msg.contains('timeout')) {
      return 'Koneksi terputus saat download. Coba lagi atau pilih kualitas lebih rendah.';
    }
    if (msg.contains('ffmpeg')) {
      return 'Gagal merge video+audio. Coba pilih 360p.';
    }
    return e.toString().replaceFirst('Exception: ', '');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 32.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.line,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              'Download from YouTube',
              style: TextStyle(
                fontSize: 32.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              'Paste a YouTube URL, choose quality, then download offline.',
              style: TextStyle(fontSize: 24.sp, color: AppColors.textDim),
            ),
            SizedBox(height: 16.h),
            _buildUrlRow(),
            if (_error != null) ...[
              SizedBox(height: 10.h),
              Text(_error!, style: TextStyle(color: Colors.redAccent, fontSize: 24.sp)),
            ],
            if (_meta != null) ...[
              SizedBox(height: 20.h),
              _buildMetaCard(),
            ],
            if (_downloading) ...[
              SizedBox(height: 16.h),
              _buildProgressRow(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildUrlRow() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _urlCtrl,
            style: TextStyle(fontSize: 28.sp, color: AppColors.text),
            decoration: InputDecoration(
              hintText: 'Paste YouTube URL...',
              hintStyle: TextStyle(color: AppColors.textDim, fontSize: 28.sp),
              filled: true,
              fillColor: AppColors.bg,
              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.line),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.line),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.lavender),
              ),
            ),
            onSubmitted: (_) => _fetchMeta(),
          ),
        ),
        SizedBox(width: 12.w),
        SizedBox(
          height: 48,
          child: ElevatedButton(
            onPressed: _fetching || _downloading ? null : _fetchMeta,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lavender,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: EdgeInsets.symmetric(horizontal: 20.w),
            ),
            child: _fetching
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : Text('Fetch',
                    style: TextStyle(
                        fontSize: 28.sp, color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        ),
      ],
    );
  }

  Widget _buildMetaCard() {
    final meta = _meta!;
    final mins = meta.duration?.inMinutes ?? 0;
    final secs = ((meta.duration?.inSeconds ?? 0) % 60).toString().padLeft(2, '0');

    return Container(
      decoration: BoxDecoration(
        color: AppColors.bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      padding: EdgeInsets.all(12.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail + title row
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: meta.thumbnails.mediumResUrl,
                  width: 120.w,
                  height: 70.h,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(
                    color: AppColors.surfaceHi,
                    child: const Center(
                        child: Icon(Icons.video_library_rounded, color: AppColors.textDim)),
                  ),
                  errorWidget: (_, __, ___) => Container(
                    color: AppColors.surfaceHi,
                    child: const Center(
                        child: Icon(Icons.video_library_rounded, color: AppColors.textDim)),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      meta.title,
                      style: TextStyle(
                          fontSize: 27.sp, fontWeight: FontWeight.w600, color: AppColors.text, height: 1.3),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4.h),
                    Text('$mins:$secs',
                        style: TextStyle(fontSize: 23.sp, color: AppColors.textDim)),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          // Quality selector
          _buildQualitySelector(),
          SizedBox(height: 14.h),
          // Download button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _downloading ? null : _download,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.lavender,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: EdgeInsets.symmetric(vertical: 13.h),
              ),
              icon: const Icon(Icons.download_rounded, color: Colors.white, size: 18),
              label: Text('Download for Offline',
                  style: TextStyle(
                      fontSize: 29.sp, color: Colors.white, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQualitySelector() {
    return Column(
      children: [
        _buildQualityChip(
          label: '360p',
          sublabel: 'Muxed · ~30 MB · cepat',
          icon: Icons.speed_rounded,
          value: '360p',
        ),
        SizedBox(height: 8.h),
        _buildQualityChip(
          label: '480p',
          sublabel: 'Merge · ~80 MB · sedang',
          icon: Icons.sd_rounded,
          value: '480p',
        ),
        SizedBox(height: 8.h),
        _buildQualityChip(
          label: '720p HD',
          sublabel: 'Merge · ~180 MB · lambat',
          icon: Icons.hd_rounded,
          value: '720p',
        ),
      ],
    );
  }

  Widget _buildQualityChip({
    required String label,
    required String sublabel,
    required IconData icon,
    required String value,
  }) {
    final selected = _quality == value;
    return GestureDetector(
      onTap: _downloading ? null : () => setState(() => _quality = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: selected ? AppColors.lavender.withValues(alpha: 0.15) : AppColors.surfaceHi,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? AppColors.lavender : AppColors.line,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon,
                size: 16,
                color: selected ? AppColors.lavender : AppColors.textDim),
            SizedBox(width: 6.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: TextStyle(
                        fontSize: 26.sp,
                        fontWeight: FontWeight.w700,
                        color: selected ? AppColors.lavender : AppColors.text,
                      )),
                  Text(sublabel,
                      style: TextStyle(fontSize: 21.sp, color: AppColors.textDim)),
                ],
              ),
            ),
            if (selected)
              const Icon(Icons.check_circle_rounded, size: 14, color: AppColors.lavender),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressRow() {
    final label = _progressLabel.isNotEmpty
        ? _progressLabel
        : 'Downloading... ${(_progress * 100).toStringAsFixed(1)}%';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: _progress,
            minHeight: 6,
            backgroundColor: AppColors.surfaceHi,
            valueColor: const AlwaysStoppedAnimation(AppColors.lavender),
          ),
        ),
        SizedBox(height: 6.h),
        Text(label, style: TextStyle(fontSize: 24.sp, color: AppColors.textDim)),
      ],
    );
  }
}

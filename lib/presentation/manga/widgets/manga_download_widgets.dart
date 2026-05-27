import 'package:auto_route/auto_route.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class MangaStorageCard extends StatelessWidget {
  const MangaStorageCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(14),
      color: AppColors.mint.withValues(alpha: 0.06),
      border: Border.all(color: AppColors.mint.withValues(alpha: 0.2)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Storage', style: Style().latin(fontSize: 36.sp, fontWeight: FontWeight.w700)),
              Text('412 MB / 2 GB', style: TextStyle(fontFamily: 'monospace', fontSize: 28.sp, color: AppColors.mint)),
            ],
          ),
          SizedBox(height: 10.h),
          LinearProgressIndicator(value: 0.2, backgroundColor: AppColors.surfaceHi, color: AppColors.mint, borderRadius: BorderRadius.circular(999), minHeight: 4),
          SizedBox(height: 12.h),
          Row(children: [
            Expanded(child: _stat('2', 'SERIES', null)),
            Container(width: 1, height: 30, color: AppColors.line),
            Expanded(child: _stat('15', 'CHAPTERS', null)),
            Container(width: 1, height: 30, color: AppColors.line),
            Expanded(child: _stat('1,842', "BUBBLES PRE-OCR'D", AppColors.lavender)),
          ]),
        ],
      ),
    );
  }

  Widget _stat(String val, String label, Color? color) {
    return Column(children: [
      Text(val, style: Style().latin(fontSize: 44.sp, fontWeight: FontWeight.w800, color: color ?? AppColors.text)),
      Text(label, style: Style().latin(fontSize: 24.sp, color: AppColors.textMuted, letterSpacing: 0.4)),
    ]);
  }
}

class MangaDownloadSettingRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String sub;
  final bool on;
  final Color tint;
  final bool isLast;

  const MangaDownloadSettingRow({
    super.key,
    required this.icon,
    required this.label,
    required this.sub,
    required this.on,
    required this.tint,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(border: isLast ? null : const Border(bottom: BorderSide(color: AppColors.line))),
      child: Row(
        children: [
          Container(
            width: 32, height: 32,
            decoration: BoxDecoration(color: tint.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, size: 16, color: tint),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Style().latin(fontSize: 36.sp, fontWeight: FontWeight.w600)),
                SizedBox(height: 1.h),
                Text(sub, style: Style().latin(fontSize: 28.sp, color: AppColors.textMuted, height: 1.4)),
              ],
            ),
          ),
          Container(
            width: 40, height: 24,
            decoration: BoxDecoration(color: on ? tint : AppColors.surfaceHi, borderRadius: BorderRadius.circular(999)),
            child: Stack(children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                top: 2, left: on ? 18 : 2,
                child: Container(width: 20, height: 20, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

class MangaDownloadJobCard extends StatelessWidget {
  final Map<String, dynamic> job;
  const MangaDownloadJobCard({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    final Color tint = job['tint'] as Color;
    final bool active = job['active'] as bool;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AppCard(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(color: tint.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
                  child: Center(child: Text((job['jp'] as String)[0], style: Style().jp(fontSize: 44.sp, fontWeight: FontWeight.w700, color: tint))),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(job['jp'], style: Style().jp(fontSize: 36.sp, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis),
                      SizedBox(height: 4.h),
                      Row(children: [
                        if (active) ...[const Icon(Icons.star, size: 10, color: AppColors.lavender), SizedBox(width: 4.w)],
                        Text(job['step'], style: Style().latin(fontSize: 28.sp, color: active ? AppColors.lavender : AppColors.textMuted, fontWeight: FontWeight.w600)),
                        Text(' · ${job['size']}', style: TextStyle(fontFamily: 'monospace', fontSize: 24.sp, color: AppColors.textDim)),
                      ]),
                    ],
                  ),
                ),
                AppIconButton(icon: active ? Icons.pause : Icons.close, color: AppColors.textMuted, size: 32, onTap: () {}),
              ],
            ),
            if (active) ...[
              SizedBox(height: 10.h),
              LinearProgressIndicator(value: job['pct'] as double, backgroundColor: AppColors.surfaceHi, color: tint, borderRadius: BorderRadius.circular(999), minHeight: 4),
            ],
          ],
        ),
      ),
    );
  }
}

class MangaOfflineSeriesCard extends StatelessWidget {
  final Map<String, dynamic> manga;
  const MangaOfflineSeriesCard({super.key, required this.manga});

  @override
  Widget build(BuildContext context) {
    final Color tint = manga['tint'] as Color;
    return GestureDetector(
      onTap: () => context.router.push(MangaReaderRoute(chapterId: 'dummy_id')),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: AppCard(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 48, height: 64,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [tint.withValues(alpha: 0.4), AppColors.drawPad]),
                ),
                clipBehavior: Clip.hardEdge,
                child: Stack(children: [
                  Positioned(right: -4, top: -2, child: Text((manga['jp'] as String)[0], style: Style().jp(fontSize: 80.sp, fontWeight: FontWeight.w700, color: const Color(0x59000000), height: 1))),
                ]),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(manga['jp'], style: Style().jp(fontSize: 36.sp, fontWeight: FontWeight.w500)),
                    SizedBox(height: 1.h),
                    Text(manga['en'], style: Style().latin(fontSize: 28.sp, color: AppColors.textMuted)),
                    SizedBox(height: 6.h),
                    Row(children: [
                      AppPill(text: 'Ch ${manga['chs']}', color: tint),
                      SizedBox(width: 6.w),
                      AppPill(text: '${manga['pages']} pages · ${manga['size']}', color: AppColors.textMuted),
                    ]),
                  ],
                ),
              ),
              AppIconButton(icon: Icons.delete_outline, color: AppColors.coral, size: 32, onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}

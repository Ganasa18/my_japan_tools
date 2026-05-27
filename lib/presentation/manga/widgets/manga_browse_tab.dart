import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_pill.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/presentation/manga/widgets/manga_shared_widgets.dart';

class MangaBrowseTab extends StatelessWidget {
  final List<Map<String, dynamic>> sources;
  final VoidCallback onLibraryRequested;

  const MangaBrowseTab({
    super.key,
    required this.sources,
    required this.onLibraryRequested,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHead(title: 'Where to read', action: 'Legal sources'),
        ...sources.map((s) => _buildSourceCard(context, s)),
        SizedBox(height: 16.h),
        _buildImportCard(),
      ],
    );
  }

  Widget _buildSourceCard(BuildContext context, Map<String, dynamic> s) {
    final badge = s['badge'];
    return GestureDetector(
      onTap: () async {
        if (s['id'] == 'mangadex') {
          final result = await context.router.push<bool>(
            const MangaDexBrowseRoute(),
          );
          if (result == true) {
            onLibraryRequested();
          }
        }
      },
      child: AppCard(
        padding: EdgeInsets.all(24.w),
        margin: EdgeInsets.only(bottom: 20.h),
        color: badge != null
            ? (s['tint'] as Color).withValues(alpha: 0.06)
            : AppColors.surface,
        child: Row(
          children: [
            Container(
              width: 80.w,
              height: 80.w,
              decoration: BoxDecoration(
                color: (s['tint'] as Color).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.center,
              child: Text(
                (s['name'] as String)[0],
                style: Style().jp(
                  fontSize: 40.sp,
                  fontWeight: FontWeight.w700,
                  color: s['tint'],
                ),
              ),
            ),
            SizedBox(width: 24.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        s['name'],
                        style: Style().latin(
                          fontSize: 32.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (badge != null) ...[
                        SizedBox(width: 12.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: s['tint'],
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            badge,
                            style: Style().latin(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.bg,
                            ),
                          ),
                        ),
                      ],
                      SizedBox(width: 12.w),
                      AppPill(text: s['legal'], color: s['tint']),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '${s['by']} · ${s['count']}',
                    style: Style().latin(
                      fontSize: 24.sp,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 24.sp,
              color: AppColors.textMuted,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImportCard() {
    return Container(
      padding: EdgeInsets.all(40.w),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.line, width: 1.5),
        borderRadius: BorderRadius.circular(24),
      ),
      alignment: Alignment.center,
      child: Column(
        children: [
          Container(
            width: 88.w,
            height: 88.w,
            decoration: BoxDecoration(
              color: AppColors.mint.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(24),
            ),
            alignment: Alignment.center,
            child: Icon(Icons.edit, color: AppColors.mint, size: 40.sp),
          ),
          SizedBox(height: 16.h),
          Text(
            'Import your own files',
            style: Style().latin(fontSize: 34.sp, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 8.h),
          Text(
            'CBZ, CBR, PDF, or a folder of images.\nOCR runs on-device during import.',
            style: Style().latin(
              fontSize: 32.sp,
              color: AppColors.textMuted,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24.h),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.mint,
              foregroundColor: AppColors.bg,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
              ),
              padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
            ),
            child: Text(
              'Pick files',
              style: Style().latin(
                fontSize: 32.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:animate_do/animate_do.dart';

@RoutePage()
class VideoReviewScreen extends StatelessWidget {
  const VideoReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
        child: Column(
          children: [
            _buildHeroSummary(),
            SizedBox(height: 12.h),
            _buildStatsRow(),
            SizedBox(height: 24.h),
            _buildSectionHeader('New vocab saved', '4 cards'),
            SizedBox(height: 10.h),
            _buildSavedVocabList(),
            SizedBox(height: 14.h),
            _buildAiQuizPromo(),
            SizedBox(height: 20.h),
            _buildActionButtons(),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.bg,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.close_rounded, color: AppColors.text, size: 24),
        onPressed: () => context.router.back(),
      ),
      titleSpacing: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'YOU FINISHED',
            style: TextStyle(
              fontSize: 11.sp,
              color: AppColors.textDim,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
          Text(
            'レストランで食べる',
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.text,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 20.w),
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.mint.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '+48 XP',
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.mint,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroSummary() {
    return FadeInDown(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.mint.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.mint.withValues(alpha: 0.25)),
        ),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 72.w,
                  height: 72.w,
                  child: CircularProgressIndicator(
                    value: 0.92,
                    strokeWidth: 6,
                    color: AppColors.mint,
                    backgroundColor: AppColors.mint.withValues(alpha: 0.1),
                  ),
                ),
                Text(
                  '92%',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                  ),
                ),
              ],
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'COMPREHENSION',
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.mint,
                      letterSpacing: 1,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'You understood 92% of the dialogue',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '24:08 watched · 38 known · 4 new',
                    style: TextStyle(
                      fontSize: 11.5.sp,
                      color: AppColors.textDim,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsRow() {
    final stats = [
      {'v': '24:08', 'l': 'WATCHED', 'c': AppColors.text},
      {'v': '4', 'l': 'NEW VOCAB', 'c': AppColors.lavender},
      {'v': '12', 'l': 'TAPPED', 'c': AppColors.blue},
    ];

    return Row(
      children: stats.map((s) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.line),
            ),
            child: Column(
              children: [
                Text(
                  s['v'] as String,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    color: s['c'] as Color,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  s['l'] as String,
                  style: TextStyle(
                    fontSize: 9.sp,
                    color: AppColors.textDim,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSectionHeader(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
          ),
        ),
        Text(
          action,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.textDim,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSavedVocabList() {
    final List<Map<String, dynamic>> saved = [
      {'kanji': '注文', 'reading': 'ちゅうもん', 'en': 'order', 'tint': AppColors.lavender, 't': '0:09:14'},
      {'kanji': '少々', 'reading': 'しょうしょう', 'en': 'a little / a moment', 'tint': AppColors.blue, 't': '0:09:48'},
      {'kanji': '召し上がる', 'reading': 'めしあがる', 'en': 'to eat (polite)', 'tint': AppColors.mint, 't': '0:12:03'},
      {'kanji': 'お会計', 'reading': 'おかいけい', 'en': 'the bill', 'tint': AppColors.coral, 't': '0:21:55'},
    ];

    return Column(
      children: saved.map((v) {
        return Container(
          margin: EdgeInsets.only(bottom: 8.h),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.line),
          ),
          child: Row(
            children: [
              Container(
                width: 44.w,
                height: 44.w,
                decoration: BoxDecoration(
                  color: (v['tint'] as Color).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    v['kanji'] as String,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.text,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      v['reading'] as String,
                      style: TextStyle(fontSize: 12.sp, color: AppColors.textDim),
                    ),
                    Text(
                      v['en'] as String,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                v['t'] as String,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 10.sp,
                  color: AppColors.textDim,
                ),
              ),
              SizedBox(width: 12.w),
              const Icon(Icons.volume_up_rounded, color: AppColors.blue, size: 24),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildAiQuizPromo() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.lavender.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.lavender.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 38.w,
            height: 38.w,
            decoration: BoxDecoration(
              color: AppColors.lavender,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.auto_awesome_rounded, color: AppColors.bg, size: 18),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quiz me on this video',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
                Text(
                  '6 AI questions · ~3 min',
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: AppColors.textDim,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.textDim),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: _buildSecondaryButton('Watch again'),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: _buildPrimaryButton('Next lesson'),
        ),
      ],
    );
  }

  Widget _buildPrimaryButton(String text) {
    return Container(
      height: 50.h,
      decoration: BoxDecoration(
        color: AppColors.mint,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                text,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.bg,
                ),
              ),
              SizedBox(width: 6.w),
              const Icon(Icons.arrow_forward_rounded, color: AppColors.bg, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryButton(String text) {
    return Container(
      height: 50.h,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(14),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.text,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

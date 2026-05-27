import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_progress_widgets.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class StorageStatCard extends StatelessWidget {
  final String totalSizeMB;
  final String limitMB;
  final double storageProgress;
  final int episodeCount;
  final String totalTime;

  const StorageStatCard({
    super.key,
    required this.totalSizeMB,
    required this.limitMB,
    required this.storageProgress,
    required this.episodeCount,
    required this.totalTime,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      color: AppColors.mint.withValues(alpha: 0.05),
      border: Border.all(color: AppColors.mint.withValues(alpha: 0.15)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Storage',
                style: Style().latin(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '$totalSizeMB MB / $limitMB MB',
                style: Style().latin(
                  fontSize: 24.sp,
                  color: AppColors.mint,
                  fontFamily: 'monospace',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          AppProgressBar(
            progress: storageProgress,
            color: AppColors.mint,
            height: 6,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildStorageStat('$episodeCount', 'EPISODES'),
              _buildDivider(),
              _buildStorageStat(totalTime, 'TOTAL TIME'),
              _buildDivider(),
              _buildStorageStat('284', 'SHADOWED', color: AppColors.lavender),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStorageStat(String val, String label, {Color? color}) {
    return Expanded(
      child: Column(
        children: [
          Text(
            val,
            style: Style().latin(
              fontSize: 42.sp,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Style().latin(
              fontSize: 20.sp,
              color: AppColors.textDim,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 24,
      color: AppColors.line,
      margin: const EdgeInsets.symmetric(horizontal: 4),
    );
  }
}

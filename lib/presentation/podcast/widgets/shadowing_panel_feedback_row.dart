import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_state.dart';
import 'package:my_japan_tools/core/services/connectivity_service.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class ShadowingPanelFeedbackRow extends StatelessWidget {
  final ShadowingPlayerState state;

  const ShadowingPanelFeedbackRow({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final session = state.lastSession!;
    final score = (session.score * 100).toInt();
    final scoreColor = score >= 70
        ? AppColors.mint
        : score >= 40
            ? const Color(0xFFFFD166)
            : AppColors.coral;

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: scoreColor.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '$score',
            style: Style().latin(fontSize: 17.sp, fontWeight: FontWeight.w800, color: scoreColor),
          ),
        ),
        const SizedBox(width: 6),
        ...session.feedbackPills.take(3).map(
          (p) => Container(
            margin: const EdgeInsets.only(left: 5),
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.coral.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.coral.withValues(alpha: 0.3)),
            ),
            child: Text(p, style: Style().latin(fontSize: 15.sp, color: AppColors.coral)),
          ),
        ),
        const Spacer(),
        if (session.aiFeedback == null)
          GestureDetector(
            onTap: () {
              if (inject<ConnectivityService>().isOnline) {
                context.read<ShadowingPlayerCubit>().getAIFeedback();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('AI feedback requires internet.'),
                    backgroundColor: AppColors.coral,
                  ),
                );
              }
            },
            child: Icon(Icons.auto_awesome_rounded, color: AppColors.coral, size: 20.sp),
          )
        else
          GestureDetector(
            onTap: () => _showAIFeedback(context, session.aiFeedback!),
            child: Icon(Icons.check_circle_rounded, color: AppColors.mint, size: 20.sp),
          ),
      ],
    );
  }

  void _showAIFeedback(BuildContext context, String feedback) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.drawPad,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 40.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.auto_awesome_rounded, color: AppColors.coral, size: 20),
                const SizedBox(width: 8),
                Text(
                  'AI Feedback',
                  style: Style().latin(fontSize: 22.sp, fontWeight: FontWeight.w700, color: AppColors.coral),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Text(feedback, style: Style().latin(fontSize: 20.sp, color: AppColors.text, height: 1.5)),
          ],
        ),
      ),
    );
  }
}

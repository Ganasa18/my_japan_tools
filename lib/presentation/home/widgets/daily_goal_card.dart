import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/application/user/user_progress_bloc.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_progress_widgets.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class DailyGoalCard extends StatelessWidget {
  const DailyGoalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserProgressBloc, UserProgressState>(
      builder: (context, state) {
        final progress = state.maybeWhen(
          loaded: (p) => p,
          orElse: () => null,
        );

        if (progress == null) return const SizedBox();

        // Let's assume daily goal is based on some logic, 
        // for now let's show a calculated percentage based on XP or similar.
        final dailyProgress = (progress.xp % 100) / 100.0; 

        return AppCard(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              AppProgressRing(
                progress: dailyProgress,
                size: 56,
                strokeWidth: 6,
                child: Text(
                  "${(dailyProgress * 100).toInt()}%",
                  style: Style().latin(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Daily Goal",
                      style: Style().latin(
                        fontSize: 14,
                        color: AppColors.textDim,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "XP: ${progress.xp} / 1000",
                      style: Style().latin(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.textDim),
            ],
          ),
        );
      },
    );
  }
}

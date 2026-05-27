import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/core/database/database_helper.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

import 'widgets/home_header.dart';
import 'widgets/daily_goal_card.dart';
import 'widgets/home_stats_row.dart';
import 'widgets/practice_mode_grid.dart';

@RoutePage()
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeader(),
              const SizedBox(height: 24),
              const DailyGoalCard(),
              const SizedBox(height: 16),
              const HomeStatsRow(),
              const SizedBox(height: 16),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: _buildAIQuizCTA(context)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildSenseiChatCTA(context)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _buildRememorizeCTA(context),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Practice modes",
                    style: Style().latin(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const PracticeModeGrid(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAIQuizCTA(BuildContext context) {
    return GestureDetector(
      onTap: () => context.router.push(const QuizGeneratorRoute()),
      child: AppCard(
        color: const Color(0xFFC2F1AE),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "AI · QUIZ",
                  style: Style().latin(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                    color: AppColors.surface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              "Personalized\nQuiz",
              style: Style().latin(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                height: 1.2,
                color: AppColors.bg,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "8 weak-spot cards ready",
              style: Style().latin(
                fontSize: 12,
                color: AppColors.bg.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSenseiChatCTA(BuildContext context) {
    return GestureDetector(
      onTap: () => context.router.push(const SenseiTopicsRoute()),
      child: AppCard(
        color: const Color(0xFFCDB4F4),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xFFC2F1AE),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "SENSEI · LIVE",
                      style: Style().latin(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                        color: AppColors.surface,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              "Chat with\nYuki",
              style: Style().latin(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                height: 1.2,
                color: AppColors.bg,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "今日は何を勉強？",
              style: Style().jp(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.bg.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRememorizeCTA(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: DatabaseHelper().getRememorizeList(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const SizedBox.shrink();
        }
        final count = snapshot.data!.length;
        return GestureDetector(
          onTap: () => context.router.push(const RememorizeListRoute()),
          child: AppCard(
            color: AppColors.coral.withValues(alpha: 0.15),
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.coral.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.bookmark_rounded,
                    color: AppColors.coral,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "DAFTAR LUPA",
                        style: Style().latin(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                          color: AppColors.coral,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Hafalkan $count kata yang kamu tandai",
                        style: Style().latin(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.text,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: AppColors.coral,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}


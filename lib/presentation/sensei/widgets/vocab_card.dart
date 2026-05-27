// lib/presentation/sensei/widgets/vocab_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/bloc/sensei/sensei_chat_cubit.dart';
import 'package:my_japan_tools/bloc/sensei/sensei_chat_state.dart';
import 'package:my_japan_tools/domain/models/sensei/sensei_models.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class VocabCard extends StatelessWidget {
  final VocabNote note;
  final VoidCallback? onSpeak;
  final VoidCallback? onBookmark;
  final bool isSpeaking;

  const VocabCard({
    super.key,
    required this.note,
    this.onSpeak,
    this.onBookmark,
    this.isSpeaking = false,
  });

  void _showDetail(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => BlocBuilder<SenseiChatCubit, SenseiChatState>(
        bloc: context.read<SenseiChatCubit>(),
        builder: (context, state) {
          final isCurrentlySpeaking = state.speakingText == note.kanji;
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            backgroundColor: AppColors.surface,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Large Kanji Header
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppColors.drawPad,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      note.kanji,
                      style: Style().jp(
                        fontSize: 42,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    note.reading,
                    style: Style().jp(
                      fontSize: 18,
                      color: AppColors.textMuted,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.lavender.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      note.jlpt,
                      style: Style().latin(
                        fontSize: 12,
                        color: AppColors.lavender,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 16),
                  Text(
                    'Meaning',
                    style: Style().latin(
                      fontSize: 12,
                      color: AppColors.textDim,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    note.meaning,
                    style: Style().latin(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _BigActionButton(
                        icon: Icons.volume_up_rounded,
                        label: 'Speak',
                        color: AppColors.blue,
                        isLoading: isCurrentlySpeaking,
                        onTap: onSpeak,
                      ),
                      const SizedBox(width: 20),
                      _BigActionButton(
                        icon: Icons.bookmark_border_rounded,
                        label: 'Save',
                        color: AppColors.lavender,
                        onTap: onBookmark,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _showDetail(context),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.surfaceHi,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            // Kanji Box (Compact)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              constraints: const BoxConstraints(minWidth: 44),
              decoration: BoxDecoration(
                color: AppColors.drawPad,
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Text(
                note.kanji,
                style: Style().jp(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
            ),
            const SizedBox(width: 10),
            // Reading + Meaning in a Row
            Expanded(
              child: Row(
                children: [
                  Text(
                    note.reading,
                    style: Style().jp(fontSize: 11, color: AppColors.textMuted),
                  ),
                  const SizedBox(width: 8),
                  const Text('·', style: TextStyle(color: AppColors.textDim)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      note.meaning,
                      style: Style().latin(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            // Action Icon
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onSpeak,
                borderRadius: BorderRadius.circular(99),
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: isSpeaking
                      ? const SizedBox(
                          width: 17,
                          height: 17,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.blue,
                          ),
                        )
                      : const Icon(
                          Icons.volume_up_rounded,
                          size: 17,
                          color: AppColors.blue,
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BigActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;
  final bool isLoading;

  const _BigActionButton({
    required this.icon,
    required this.label,
    required this.color,
    this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: isLoading
                ? SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      color: color,
                    ),
                  )
                : Icon(icon, color: color, size: 28),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Style().latin(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }
}

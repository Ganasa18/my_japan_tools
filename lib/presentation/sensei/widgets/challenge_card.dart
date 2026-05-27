// lib/presentation/sensei/widgets/challenge_card.dart
// Fill-in-the-blank challenge card rendered inside a Sensei chat bubble.

import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/sensei/sensei_models.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class ChallengeCard extends StatefulWidget {
  final ChallengeNote challenge;
  const ChallengeCard({super.key, required this.challenge});

  @override
  State<ChallengeCard> createState() => _ChallengeCardState();
}

class _ChallengeCardState extends State<ChallengeCard> {
  final _ctrl = TextEditingController();
  bool _submitted = false;
  bool _correct = false;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _submit() {
    final answer = _ctrl.text.trim();
    if (answer.isEmpty) return;
    setState(() {
      _submitted = true;
      _correct = answer.toLowerCase() == widget.challenge.answer.toLowerCase();
    });
  }

  String _buildDisplay() {
    if (!_submitted) return widget.challenge.sentence;
    // Replace ___ with the correct answer in the display
    return widget.challenge.sentence.replaceFirst('___', '[${widget.challenge.answer}]');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.blue.withValues(alpha: 0.07),
        border: Border.all(color: AppColors.blue.withValues(alpha: 0.25)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.blue.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.edit_note_rounded, size: 12, color: AppColors.blue),
                    const SizedBox(width: 4),
                    Text('Tantangan!', style: Style().latin(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppColors.blue)),
                  ],
                ),
              ),
              if (widget.challenge.hint.isNotEmpty) ...[
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.challenge.hint,
                    style: Style().latin(fontSize: 10.5, color: AppColors.textMuted),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 10),
          // Sentence display
          Text(
            _buildDisplay(),
            style: Style().jp(fontSize: 17, height: 1.5, color: AppColors.text),
          ),
          const SizedBox(height: 12),
          if (!_submitted) ...[
            // Input row
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ctrl,
                    style: Style().jp(fontSize: 15),
                    decoration: InputDecoration(
                      hintText: 'Isi bagian ___',
                      hintStyle: Style().latin(fontSize: 13, color: AppColors.textMuted),
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      filled: true,
                      fillColor: AppColors.surface,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: AppColors.line),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: AppColors.line),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: AppColors.blue),
                      ),
                    ),
                    onSubmitted: (_) => _submit(),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _submit,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.blue,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.check_rounded, color: AppColors.bg, size: 18),
                  ),
                ),
              ],
            ),
          ] else ...[
            // Result
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: (_correct ? AppColors.mint : AppColors.coral).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(
                    _correct ? Icons.check_circle_rounded : Icons.cancel_rounded,
                    size: 16,
                    color: _correct ? AppColors.mint : AppColors.coral,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _correct
                          ? '正解！ "${widget.challenge.answer}" — bagus sekali！'
                          : '惜しい！Jawabannya "${widget.challenge.answer}". Coba ingat lagi ya！',
                      style: Style().latin(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _correct ? AppColors.mint : AppColors.coral,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

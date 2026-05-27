// lib/presentation/sensei/widgets/chat_bubble.dart
import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/sensei/sensei_models.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/challenge_card.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/sensei_avatar.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/grammar_card.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/vocab_card.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

// ── User bubble ──────────────────────────────────────────────────

class UserBubble extends StatelessWidget {
  final ChatMessage message;

  const UserBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final timeStr = _fmt(message.timestamp);
    return Align(
      alignment: Alignment.centerRight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            constraints: const BoxConstraints(maxWidth: 300),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: const BoxDecoration(
              color: AppColors.lavender,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(6),
              ),
            ),
            child: Text(
              message.jpText,
              style: Style().jp(
                fontSize: 14,
                color: AppColors.bg,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            timeStr,
            style: Style().latin(fontSize: 10, color: AppColors.textDim),
          ),
        ],
      ),
    );
  }
}

// ── Sensei bubble ────────────────────────────────────────────────

class SenseiBubble extends StatelessWidget {
  final ChatMessage message;
  final VoidCallback? onSpeak;
  final Function(String)? onSpeakText;
  final bool isSpeaking;
  final String? speakingText;

  const SenseiBubble({
    super.key,
    required this.message,
    this.onSpeak,
    this.onSpeakText,
    this.isSpeaking = false,
    this.speakingText,
  });

  @override
  Widget build(BuildContext context) {
    final timeStr = _fmt(message.timestamp);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const SenseiAvatar(size: 28),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Main bubble
              Container(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                    bottomLeft: Radius.circular(6),
                  ),
                  border: Border.all(color: AppColors.line),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Correction tag
                    if (message.correctionNote != null) ...[
                      _CorrectionTag(note: message.correctionNote!),
                      const SizedBox(height: 8),
                    ],
                    // Japanese text
                    Text(
                      message.jpText,
                      style: Style().jp(fontSize: 16, color: AppColors.text),
                    ),
                    // English translation
                    if (message.enText.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        message.enText,
                        style: Style().latin(
                          fontSize: 12,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                    // Speak button footer
                    const SizedBox(height: 10),
                    const Divider(color: AppColors.line, height: 1, thickness: 1),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            debugPrint('SenseiBubble: onSpeak icon tapped');
                            onSpeak?.call();
                          },
                          borderRadius: BorderRadius.circular(99),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: isSpeaking
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: AppColors.blue,
                                    ),
                                  )
                                : const Icon(
                                    Icons.volume_up_rounded,
                                    size: 18,
                                    color: AppColors.blue,
                                  ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Ketuk kata untuk mencari arti',
                          style: Style().latin(
                            fontSize: 11,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                    // Grammar notes
                    for (final g in message.grammarNotes) ...[
                      const SizedBox(height: 10),
                      GrammarCard(
                        note: g,
                        onSpeak: () => onSpeakText?.call(g.example),
                        isSpeaking: speakingText == g.example,
                      ),
                    ],
                    // Vocab notes
                    for (final v in message.vocabNotes) ...[
                      const SizedBox(height: 8),
                      VocabCard(
                        note: v,
                        onSpeak: () => onSpeakText?.call(v.kanji),
                        isSpeaking: speakingText == v.kanji,
                      ),
                    ],
                    // Fill-in-the-blank challenge (if any)
                    if (message.challenge != null) ...
                      [ChallengeCard(challenge: message.challenge!)],
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Text(
                  timeStr,
                  style: Style().latin(fontSize: 10, color: AppColors.textDim),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Correction tag ───────────────────────────────────────────────

class _CorrectionTag extends StatelessWidget {
  final String note;
  const _CorrectionTag({required this.note});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.mint.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.mint.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Text(
              'Almost!',
              style: Style().latin(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppColors.mint,
                letterSpacing: 0.6,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              note,
              style: Style().latin(fontSize: 12, color: AppColors.textMuted),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Time formatter ───────────────────────────────────────────────

String _fmt(DateTime t) =>
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart';
import 'package:my_japan_tools/presentation/widgets/kanji_writer_canvas.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class WritingArea extends StatefulWidget {
  final QuizModel question;

  const WritingArea({super.key, required this.question});

  @override
  State<WritingArea> createState() => _WritingAreaState();
}

class _WritingAreaState extends State<WritingArea> {
  final GlobalKey<KanjiWriterCanvasState> _canvasKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final kanji =
        widget.question.targetKanji ??
        (widget.question.correctAnswer.length == 1
            ? widget.question.correctAnswer
            : null);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Tulis kanji berikut",
          style: Style().latin(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 8),
        if (kanji != null)
          Text(
            kanji,
            style: Style().jp(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
        const SizedBox(height: 16),
        AspectRatio(
          aspectRatio: 1.0,
          child: KanjiWriterCanvas(
            key: _canvasKey,
            ghostText: kanji,
            strokeCountText: "TULIS DISINI",
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _canvasKey.currentState?.undo(),
                icon: const Icon(Icons.undo_rounded, size: 18),
                label: const Text("Undo"),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.textDim,
                  side: const BorderSide(color: AppColors.line),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _canvasKey.currentState?.clear(),
                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                label: const Text("Hapus"),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.coral,
                  side: BorderSide(color: AppColors.coral.withValues(alpha: 0.4)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

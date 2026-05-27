import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

void showExportDoneDialog(
  BuildContext context, {
  required String title,
  required String filePath,
  required String summary,
}) {
  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Row(
        children: [
          const Icon(Icons.check_circle_rounded,
              color: AppColors.mint, size: 22),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: Style().latin(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text),
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(summary,
              style: Style().latin(fontSize: 12, color: AppColors.textDim)),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.surfaceHi,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.line),
            ),
            child: Text(
              filePath,
              style: Style().latin(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: AppColors.mint),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Salin file ini ke PC / Google Drive untuk backup.',
            style:
                Style().latin(fontSize: 11, color: AppColors.textMuted, height: 1.5),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: Text('OK',
              style: Style().latin(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.mint)),
        ),
      ],
    ),
  );
}

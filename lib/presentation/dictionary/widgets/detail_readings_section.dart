import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class ReadingsSection extends StatelessWidget {
  final String? onYomi;
  final String? kunYomi;
  final bool hideFurigana;

  const ReadingsSection({
    super.key,
    this.onYomi,
    this.kunYomi,
    this.hideFurigana = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Text(
              'READINGS',
              style: Style().latin(fontSize: 10.5, fontWeight: FontWeight.bold, color: AppColors.textDim, letterSpacing: 1.6),
            ),
          ),
          const SizedBox(height: 10),
          if (onYomi != null && onYomi!.isNotEmpty)
            _buildRow(title: "On'yomi", iconText: '音', reading: onYomi!, color: AppColors.mint),
          if (onYomi != null && onYomi!.isNotEmpty && kunYomi != null && kunYomi!.isNotEmpty)
            const SizedBox(height: 8),
          if (kunYomi != null && kunYomi!.isNotEmpty)
            _buildRow(title: "Kun'yomi", iconText: '訓', reading: kunYomi!, color: AppColors.blue),
        ],
      ),
    );
  }

  Widget _buildRow({
    required String title,
    required String iconText,
    required String reading,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.18)),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
                color: color.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(10)),
            alignment: Alignment.center,
            child: Text(iconText,
                style: Style()
                    .jp(fontSize: 15, fontWeight: FontWeight.bold, color: color)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title.toUpperCase(),
                    style: Style().latin(
                        fontSize: 9.5,
                        fontWeight: FontWeight.bold,
                        color: color,
                        letterSpacing: 1.6)),
                const SizedBox(height: 2),
                hideFurigana
                    ? Container(
                        height: 20,
                        width: 80,
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      )
                    : Text(reading,
                        style: Style().jp(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: AppColors.text)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

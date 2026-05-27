import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/dictionary/dictionary_model.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:photo_view/photo_view.dart';

class KanjiHeroCard extends StatelessWidget {
  final DictionaryEntry entry;
  final Color levelColor;
  final Animation<double> flipAnimation;
  final File? mnemonicImage;
  final String? radicalVariant;
  final VoidCallback onTap;
  final bool hideFurigana;

  const KanjiHeroCard({
    super.key,
    required this.entry,
    required this.levelColor,
    required this.flipAnimation,
    required this.onTap,
    this.mnemonicImage,
    this.radicalVariant,
    this.hideFurigana = false,
  });

  void _openFullscreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              PhotoView(
                imageProvider: FileImage(mnemonicImage!),
                minScale: PhotoViewComputedScale.contained,
                maxScale: PhotoViewComputedScale.covered * 4,
                backgroundDecoration: const BoxDecoration(color: Colors.black),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.close_rounded, color: Colors.white, size: 20),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: mnemonicImage != null ? () => _openFullscreen(context) : null,
      child: AnimatedBuilder(
        animation: flipAnimation,
        builder: (_, __) {
          final angle = flipAnimation.value;
          final showFront = angle < pi / 2;
          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            child: showFront
                ? _buildFront()
                : Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..rotateY(pi),
                    child: _buildBack(),
                  ),
          );
        },
      ),
    );
  }

  Widget _buildFront() {
    final lc = levelColor;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      decoration: BoxDecoration(
        color: lc.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: lc.withValues(alpha: 0.28)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
            child: Column(
              children: [
                if (entry.radical != null) _buildRadicalRow(),
                const SizedBox(height: 8),
                Text(
                  entry.kanji,
                  style: Style().jp(fontSize: 140, fontWeight: FontWeight.bold, height: 1.1, color: lc),
                ),
                const SizedBox(height: 8),
                hideFurigana
                    ? Center(
                        child: Column(
                          children: [
                            Container(
                              height: 26,
                              width: 130,
                              decoration: BoxDecoration(
                                color: AppColors.surfaceHi,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              height: 16,
                              width: 90,
                              decoration: BoxDecoration(
                                color: AppColors.surfaceHi,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ],
                        ),
                      )
                    : Column(
                        children: [
                          Text(
                            entry.meaningId,
                            style: Style().latin(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.text),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            entry.meaning,
                            style: Style().latin(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textMuted),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: lc.withValues(alpha: 0.2))),
            ),
            child: Row(
              children: [
                _buildStatItem('Strokes', entry.radical?.strokeCount.toString() ?? '-', 0),
                _buildStatItem('JLPT', entry.level, 1, valueColor: lc),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRadicalRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'RADICAL',
          style: Style().latin(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textDim, letterSpacing: 1.6),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.surfaceHi,
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: AppColors.line),
          ),
          child: Row(
            children: [
              Text(radicalVariant ?? entry.radical!.character, style: Style().jp(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textMuted)),
              const SizedBox(width: 6),
              Text(entry.radical!.name, style: Style().latin(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textDim)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(String label, String value, int index, {Color? valueColor}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          border: index == 0 ? null : const Border(left: BorderSide(color: AppColors.line)),
        ),
        child: Column(
          children: [
            Text(value, style: Style().latin(fontSize: 15, fontWeight: FontWeight.bold, color: valueColor ?? AppColors.text)),
            const SizedBox(height: 2),
            Text(label.toUpperCase(), style: Style().latin(fontSize: 9.5, fontWeight: FontWeight.w600, color: AppColors.textDim, letterSpacing: 1.2)),
          ],
        ),
      ),
    );
  }

  Widget _buildBack() {
    final lc = levelColor;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      height: 280,
      decoration: BoxDecoration(
        color: lc.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: lc.withValues(alpha: 0.28)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(23),
        child: mnemonicImage != null
            ? Image.file(mnemonicImage!, fit: BoxFit.cover, width: double.infinity, height: double.infinity)
            : Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.add_photo_alternate_outlined, color: AppColors.textDim, size: 40),
                    const SizedBox(height: 10),
                    Text('Belum ada gambar mnemonic', style: Style().latin(fontSize: 13, color: AppColors.textDim)),
                    const SizedBox(height: 4),
                    Text(
                      'Tap ikon upload di atas untuk menambah',
                      style: Style().latin(fontSize: 11, color: AppColors.textDim.withValues(alpha: 0.6)),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

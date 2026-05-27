import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/config/app_config.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class BubbleModel {
  final double x;
  final double y;
  final double w;
  final String text;
  final bool tappable;
  final bool highlight;
  final bool vertical;
  final String shape;

  const BubbleModel({
    required this.x,
    required this.y,
    this.w = 70,
    required this.text,
    this.tappable = false,
    this.highlight = false,
    this.vertical = true,
    this.shape = 'oval',
  });
}

class MangaPanel extends StatelessWidget {
  final Color bg;
  final String? glyph;
  final List<BubbleModel> bubbles;
  final String? frameLabel;
  final double? aspectRatio;
  final double? height;

  const MangaPanel({
    super.key,
    required this.bg,
    this.glyph,
    this.bubbles = const [],
    this.frameLabel,
    this.aspectRatio = 4 / 5,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    Widget content = Container(
      height: height,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.black, width: 2),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Abstract gradient
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(-0.4, -0.4),
                radius: 0.6,
                colors: [Color(0x14FFFFFF), Colors.transparent],
              ),
            ),
          ),
          if (glyph != null)
            Positioned(
              right: -10,
              bottom: -20,
              child: Text(
                glyph!,
                style: Style().jp(
                  fontSize: 160.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0x2E000000), // rgba(0,0,0,0.18)
                  height: 1,
                ),
              ),
            ),
          // Halftone dots overlay
          CustomPaint(painter: HalftonePainter(opacity: 0.18)),
          ...bubbles.map((b) => _buildBubble(b)),
          if (frameLabel != null)
            Positioned(
              top: 4,
              left: 6,
              child: Text(
                frameLabel!,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 9,
                  color: Color(0x66000000), // rgba(0,0,0,0.4)
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    );

    if (aspectRatio != null && height == null) {
      return AspectRatio(aspectRatio: aspectRatio!, child: content);
    }
    return content;
  }

  Widget _buildBubble(BubbleModel b) {
    final double radius = b.shape == 'jagged'
        ? 0
        : (b.shape == 'rect' ? 6 : 999);
    final Color border = b.highlight ? AppColors.coral : Colors.black;

    return Positioned(
      left: 0,
      top: 0,
      right: 0,
      bottom: 0,
      child: Align(
        alignment: FractionalOffset(b.x / 100, b.y / 100),
        child: Container(
          width: b.w,
          constraints: BoxConstraints(minHeight: b.w * 1.1),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: border, width: b.highlight ? 2.5 : 2),
            borderRadius: b.shape == 'oval'
                ? BorderRadius.circular(b.w)
                : BorderRadius.circular(radius),
            boxShadow: b.highlight
                ? [
                    BoxShadow(
                      color: AppColors.coral.withValues(alpha: 0.2),
                      blurRadius: 0,
                      spreadRadius: 6,
                    ),
                  ]
                : null,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Center(
                child: Text(
                  b.text,
                  style: Style().jp(
                    fontSize: 28.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    height: 1.25,
                  ),
                  textAlign: TextAlign.center,
                  // writingMode logic isn't native in Text, would need custom vertical widget
                ),
              ),
              if (b.tappable)
                Positioned(
                  top: -12,
                  right: -12,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: AppColors.lavender,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.auto_awesome,
                        size: 8,
                        color: AppColors.bg,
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
}

class HalftonePainter extends CustomPainter {
  final double opacity;
  HalftonePainter({required this.opacity});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black.withValues(alpha: opacity);
    const double spacing = 6.0;
    const double radius = 0.8;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SectionHead extends StatelessWidget {
  final String title;
  final String? action;

  const SectionHead({super.key, required this.title, this.action});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Style().latin(
              fontSize: AppSetting.setFontSize(32),
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          if (action != null)
            Text(
              action!,
              style: Style().latin(
                fontSize: AppSetting.setFontSize(28),
                color: AppColors.textDim,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }
}

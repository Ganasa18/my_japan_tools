import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/manga/manga_bubble.dart';

class BubbleOverlay extends StatelessWidget {
  final List<MangaBubble> bubbles;

  // Original pixel dimensions of the source image from MLKit — used to map
  // bounding box coordinates to the "contained" display rect on screen.
  final Size? imageSize;

  final Function(MangaBubble) onTap;

  const BubbleOverlay({
    super.key,
    required this.bubbles,
    required this.onTap,
    this.imageSize,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final containerW = constraints.maxWidth;
        final containerH = constraints.maxHeight;

        double scale = 1.0;
        double offsetX = 0;
        double offsetY = 0;

        if (imageSize != null && imageSize!.width > 0 && imageSize!.height > 0) {
          final scaleX = containerW / imageSize!.width;
          final scaleY = containerH / imageSize!.height;
          // photo_view uses BoxFit.contain — image is scaled by the smaller factor
          scale = scaleX < scaleY ? scaleX : scaleY;
          // Letterbox/pillarbox offset to center the image
          offsetX = (containerW - imageSize!.width * scale) / 2;
          offsetY = (containerH - imageSize!.height * scale) / 2;
        }

        return Stack(
          children: bubbles.map((bubble) {
            final rect = bubble.boundingBox;
            return Positioned(
              left: rect.left * scale + offsetX,
              top: rect.top * scale + offsetY,
              width: rect.width * scale,
              height: rect.height * scale,
              child: GestureDetector(
                onTap: () => onTap(bubble),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.purple.withValues(alpha: 0.6),
                      width: 1.5,
                    ),
                    color: Colors.purple.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

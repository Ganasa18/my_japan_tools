import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:my_japan_tools/domain/models/manga/manga_bubble.dart';

class MangaOcrDataSource {
  late final TextRecognizer _textRecognizer;

  MangaOcrDataSource() {
    _textRecognizer = TextRecognizer(script: TextRecognitionScript.japanese);
  }

  Future<List<MangaBubble>> recognizePage(File imageFile) async {
    try {
      final inputImage = InputImage.fromFile(imageFile);
      final RecognizedText recognizedText = await _textRecognizer.processImage(inputImage);

      final List<MangaBubble> bubbles = [];

      for (TextBlock block in recognizedText.blocks) {
        if (block.text.trim().isEmpty) continue;

        bubbles.add(MangaBubble(
          boundingBox: block.boundingBox,
          rawText: block.text,
        ));
      }

      return bubbles;
    } catch (e) {
      rethrow;
    }
  }

  void dispose() {
    _textRecognizer.close();
  }
}

import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

/// Manages downloading and caching of Kokoro-82M model assets.
///
/// Assets:
///   - ONNX model  : onnx-community/Kokoro-82M-ONNX  (model.onnx ~290MB)
///   - Voice files : hexgrad/Kokoro-82M               (voices/*.pt ~1-5MB each)
///
/// All files are stored in: <documents>/kokoro/
class KokoroAssetsManager {
  // ---- All Japanese voices from hexgrad/Kokoro-82M/voices ----
  static const japaneseFemaleVoices = [
    'jf_alpha', // ⭐ Recommended — clearest pronunciation
    'jf_gongitsune',
    'jf_nezumi',
    'jf_tebukuro',
  ];

  static const japaneseMaleVoices = [
    'jm_kumo',
    // 'jm_santa',
    // 'jm_takodachi',
  ];

  static List<String> get allVoices => [
    ...japaneseFemaleVoices,
    ...japaneseMaleVoices,
  ];

  // ---- HuggingFace URLs (v1.0) ----
  static String _voiceUrl(String voice) =>
      'https://huggingface.co/onnx-community/Kokoro-82M-v1.0-ONNX/resolve/main/voices/$voice.bin';

  // v1.0 ONNX Models
  static const modelOptions = [
    'model_quantized.onnx',
    'model_q8f16.onnx',
    'model_q4f16.onnx',
    'model_fp16.onnx',
    'model.onnx',
  ];

  static String _modelUrl(String modelName) =>
      'https://huggingface.co/onnx-community/Kokoro-82M-v1.0-ONNX/resolve/main/onnx/$modelName';

  static const _tokensUrl =
      'https://huggingface.co/onnx-community/Kokoro-82M-v1.0-ONNX/resolve/main/tokenizer.json';

  // ---- Local paths ----
  static Future<Directory> get _kokoroDir async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory('${docs.path}/kokoro');
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  static Future<String> modelPath(String modelName) async =>
      '${(await _kokoroDir).path}/$modelName';

  static Future<String> get tokensPath async =>
      '${(await _kokoroDir).path}/tokenizer.json';

  static Future<String> voicePath(String voice) async =>
      '${(await _kokoroDir).path}/$voice.bin';

  // ---- Status checks ----
  static Future<bool> isModelReady(String modelName) async =>
      File(await modelPath(modelName)).existsSync();

  static Future<bool> isVoiceReady(String voice) async =>
      File(await voicePath(voice)).existsSync();

  static Future<Map<String, bool>> getAllVoiceStatus() async {
    final result = <String, bool>{};
    for (final v in allVoices) {
      result[v] = await isVoiceReady(v);
    }
    return result;
  }

  static Future<double> totalStorageUsedMB() async {
    final dir = await _kokoroDir;
    double total = 0;
    await for (final entity in dir.list()) {
      if (entity is File) {
        total += await entity.length();
      }
    }
    return total / (1024 * 1024);
  }

  // ---- Download with progress callback ----
  static Future<void> downloadFile({
    required String url,
    required String savePath,
    void Function(double progress)? onProgress,
    void Function(String error)? onError,
  }) async {
    try {
      final request = http.Request('GET', Uri.parse(url));
      final response = await request.send();

      if (response.statusCode != 200) {
        onError?.call('HTTP ${response.statusCode}');
        return;
      }

      final totalBytes = response.contentLength ?? 0;
      int downloadedBytes = 0;

      final file = File(savePath);
      final sink = file.openWrite();

      await for (final chunk in response.stream) {
        sink.add(chunk);
        downloadedBytes += chunk.length;
        if (totalBytes > 0) {
          onProgress?.call(downloadedBytes / totalBytes);
        }
      }

      await sink.flush();
      await sink.close();
    } catch (e) {
      onError?.call(e.toString());
    }
  }

  /// Download ONNX model + tokens.txt
  static Future<void> downloadModel(
    String modelName, {
    void Function(double progress, String label)? onProgress,
    void Function(String error)? onError,
  }) async {
    final mPath = await modelPath(modelName);
    final tPath = await tokensPath;

    onProgress?.call(0, 'Downloading model ($modelName)...');
    await downloadFile(
      url: _modelUrl(modelName),
      savePath: mPath,
      onProgress: (p) => onProgress?.call(
        p * 0.9,
        'Downloading model... ${(p * 100).toInt()}%',
      ),
      onError: onError,
    );

    onProgress?.call(0.9, 'Downloading tokens...');
    await downloadFile(url: _tokensUrl, savePath: tPath, onError: onError);
    onProgress?.call(1.0, 'Model ready');
  }

  /// Download a single voice file
  static Future<void> downloadVoice(
    String voice, {
    void Function(double progress)? onProgress,
    void Function(String error)? onError,
  }) async {
    final vPath = await voicePath(voice);
    await downloadFile(
      url: _voiceUrl(voice),
      savePath: vPath,
      onProgress: onProgress,
      onError: onError,
    );
  }

  /// Download all voices sequentially
  static Future<void> downloadAllVoices({
    void Function(String voice, double progress)? onProgress,
    void Function(String error)? onError,
  }) async {
    for (final voice in allVoices) {
      await downloadVoice(
        voice,
        onProgress: (p) => onProgress?.call(voice, p),
        onError: onError,
      );
    }
  }

  /// Delete all cached assets (for reset / free space)
  static Future<void> clearCache() async {
    final dir = await _kokoroDir;
    await for (final entity in dir.list()) {
      await entity.delete();
    }
  }
}

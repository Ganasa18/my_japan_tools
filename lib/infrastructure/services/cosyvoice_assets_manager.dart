import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class CosyVoiceAssetsManager {
  static const String hfBaseUrl = 'https://huggingface.co/ayousanz/cosy-voice3-onnx/resolve/main';

  static const Map<String, String> requiredModels = {
    'speech_tokenizer': 'speech_tokenizer_v3.onnx',
    'llm_initial': 'llm_backbone_initial_fp16.onnx',
    'llm_decode': 'llm_backbone_decode_fp16.onnx',
    'llm_decoder': 'llm_decoder_fp16.onnx',
    'llm_speech_embedding': 'llm_speech_embedding_fp16.onnx',
    'text_embedding': 'text_embedding_fp32.onnx',
    'flow_pre_lookahead': 'flow_pre_lookahead_fp16.onnx',
    'flow_speaker_projection': 'flow_speaker_projection_fp16.onnx',
    'flow': 'flow.decoder.estimator.fp16.onnx',
    'flow_embedding': 'flow_token_embedding_fp16.onnx',
    'hift': 'hift_source_generator_fp32.onnx',
    'hift_f0': 'hift_f0_predictor_fp32.onnx',
    'hift_decoder': 'hift_decoder_fp32.onnx',
    'speaker_embedding': 'campplus.onnx',
    'vocab': 'vocab.json',
    'tokenizer_config': 'tokenizer_config.json',
    'merges': 'merges.txt',
  };

  static Future<String> getModelPath(String modelKey) async {
    final dir = await getApplicationDocumentsDirectory();
    final fileName = requiredModels[modelKey];
    return '${dir.path}/cosyvoice/$fileName';
  }

  static Future<bool> isEngineReady() async {
    for (var key in requiredModels.keys) {
      if (!await isFileReady(key)) return false;
    }
    return true;
  }

  static Future<void> downloadFile({
    required String url,
    required String savePath,
    Function(double progress)? onProgress,
  }) async {
    final file = File(savePath);
    if (!file.parent.existsSync()) {
      await file.parent.create(recursive: true);
    }

    final dio = Dio();
    try {
      await dio.download(
        url,
        savePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            onProgress?.call(received / total);
          }
        },
      );
    } catch (e) {
      debugPrint("COSYVOICE DOWNLOAD ERROR: $e");
      rethrow;
    }
  }

  static Future<bool> isFileReady(String modelKey) async {
    final path = await getModelPath(modelKey);
    final file = File(path);
    final exists = file.existsSync() && file.lengthSync() > 0;
    return exists;
  }

  static Future<void> auditAssets() async {
    debugPrint("--- COSYVOICE ASSET AUDIT ---");
    int foundCount = 0;
    for (var entry in requiredModels.entries) {
      final path = await getModelPath(entry.key);
      final file = File(path);
      if (file.existsSync()) {
        final sizeMB = (file.lengthSync() / (1024 * 1024)).toStringAsFixed(2);
        debugPrint("✅ [${entry.key}] FOUND: ${entry.value} ($sizeMB MB)");
        foundCount++;
      } else {
        debugPrint("❌ [${entry.key}] MISSING: ${entry.value}");
      }
    }
    debugPrint("AUDIT SUMMARY: $foundCount/${requiredModels.length} files ready.");
    debugPrint("-----------------------------");
  }

  static Future<Map<String, bool>> getAllStatus() async {
    final Map<String, bool> status = {};
    for (var key in requiredModels.keys) {
      status[key] = await isFileReady(key);
    }
    return status;
  }

  static Future<Map<String, String>> getAllPaths() async {
    final Map<String, String> paths = {};
    for (var key in requiredModels.keys) {
      paths[key] = await getModelPath(key);
    }
    return paths;
  }

  static Future<void> downloadAll({
    required Function(String key, double progress) onProgress,
    required Function(String error) onError,
  }) async {
    for (var key in requiredModels.keys) {
      final isReady = await isFileReady(key);
      if (isReady) continue;

      final path = await getModelPath(key);
      final fileName = requiredModels[key]!;
      final url = '$hfBaseUrl/$fileName';

      try {
        await downloadFile(
          url: url,
          savePath: path,
          onProgress: (p) => onProgress(key, p),
        );
      } catch (e) {
        onError("Failed to download $key: $e");
      }
    }
  }

  static Future<double> totalStorageUsedMB() async {
    final dir = await getApplicationDocumentsDirectory();
    final cosyDir = Directory('${dir.path}/cosyvoice');
    if (!cosyDir.existsSync()) return 0;

    int totalSize = 0;
    await for (var file in cosyDir.list(recursive: true)) {
      if (file is File) {
        totalSize += await file.length();
      }
    }
    return totalSize / (1024 * 1024);
  }
}

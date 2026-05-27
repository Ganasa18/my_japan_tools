import 'dart:async';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:flutter_onnxruntime/flutter_onnxruntime.dart';
import 'package:my_japan_tools/domain/repositories/tts/tts_repository.dart';
import 'package:my_japan_tools/infrastructure/services/cosyvoice_assets_manager.dart';
import 'package:my_japan_tools/infrastructure/datasource/local/cosyvoice_tokenizer.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

part 'cosyvoice_types.dart';
part 'cosyvoice_worker.dart';
part 'cosyvoice_helpers.dart';

class CosyVoiceOnnxDatasource implements TtsRepository {
  final double speed;
  final AudioPlayer _audioPlayer = AudioPlayer();

  Isolate? _isolate;
  SendPort? _sendPort;
  final _receivePort = ReceivePort();
  bool _isInitializing = false;

  CosyVoiceOnnxDatasource({required this.speed});

  Future<void> _ensureInitialized() async {
    if (_sendPort != null || _isInitializing) return;
    _isInitializing = true;
    try {
      debugPrint('COSYVOICE: Spawning background worker...');
      final token = RootIsolateToken.instance!;
      _isolate = await Isolate.spawn(_inferenceWorker, (
        token,
        _receivePort.sendPort,
      ));

      final completer = Completer<SendPort>();
      _receivePort.listen((message) {
        if (message is SendPort) {
          completer.complete(message);
        } else if (message is List<double>) {
          _playAudio(message);
        } else if (message is String) {
          debugPrint('COSYVOICE WORKER: $message');
        }
      });

      _sendPort = await completer.future;
      debugPrint('COSYVOICE: Worker ready');
    } catch (e) {
      debugPrint('COSYVOICE INIT ERROR: $e');
      rethrow;
    } finally {
      _isInitializing = false;
    }
  }

  @override
  Future<void> speak(
    String text, {
    String voice = 'default',
    bool smooth = false,
  }) async {
    try {
      await _ensureInitialized();
      final assetPaths = await CosyVoiceAssetsManager.getAllPaths();
      _sendPort?.send(
        _CosyVoiceTask(
          text: text,
          voice: voice,
          speed: speed,
          assetPaths: assetPaths,
          replyPort: _receivePort.sendPort,
        ),
      );
    } catch (e) {
      debugPrint('COSYVOICE SPEAK ERROR: $e');
    }
  }

  @override
  Future<void> stop() async => _audioPlayer.stop();

  @override
  Future<bool> isModelReady() async => CosyVoiceAssetsManager.isEngineReady();

  @override
  Future<void> downloadModel() async {}

  Future<void> dispose() async {
    _sendPort?.send('dispose');
    _receivePort.close();
    _isolate?.kill();
    await _audioPlayer.dispose();
  }

  Future<void> _playAudio(List<double> samples) async {
    if (samples.isEmpty) {
      debugPrint('COSYVOICE: No audio to play.');
      return;
    }
    try {
      final int16Data = Int16List(samples.length);
      for (int i = 0; i < samples.length; i++) {
        int16Data[i] = (samples[i].clamp(-1.0, 1.0) * 32767).toInt();
      }
      final header = _wavHeader(int16Data.lengthInBytes, _kSampleRate);
      final wavBytes = BytesBuilder()
        ..add(header)
        ..add(int16Data.buffer.asUint8List());
      await _audioPlayer.play(BytesSource(wavBytes.toBytes()));
    } catch (e) {
      debugPrint('COSYVOICE AUDIO ERROR: $e');
    }
  }

  Uint8List _wavHeader(int dataLen, int sampleRate) {
    final h = ByteData(44);
    // RIFF
    h.setUint8(0, 0x52);
    h.setUint8(1, 0x49);
    h.setUint8(2, 0x46);
    h.setUint8(3, 0x46);
    h.setUint32(4, 36 + dataLen, Endian.little);
    // WAVE
    h.setUint8(8, 0x57);
    h.setUint8(9, 0x41);
    h.setUint8(10, 0x56);
    h.setUint8(11, 0x45);
    // fmt
    h.setUint8(12, 0x66);
    h.setUint8(13, 0x6D);
    h.setUint8(14, 0x74);
    h.setUint8(15, 0x20);
    h.setUint32(16, 16, Endian.little);
    h.setUint16(20, 1, Endian.little); // PCM
    h.setUint16(22, 1, Endian.little); // mono
    h.setUint32(24, sampleRate, Endian.little);
    h.setUint32(28, sampleRate * 2, Endian.little);
    h.setUint16(32, 2, Endian.little);
    h.setUint16(34, 16, Endian.little);
    // data
    h.setUint8(36, 0x64);
    h.setUint8(37, 0x61);
    h.setUint8(38, 0x74);
    h.setUint8(39, 0x61);
    h.setUint32(40, dataLen, Endian.little);
    return h.buffer.asUint8List();
  }
}

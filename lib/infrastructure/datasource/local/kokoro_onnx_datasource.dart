import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:convert';
import 'package:flutter_onnxruntime/flutter_onnxruntime.dart';
import 'package:my_japan_tools/domain/repositories/tts/tts_repository.dart';
import 'package:my_japan_tools/infrastructure/services/kokoro_assets_manager.dart';
import 'package:path_provider/path_provider.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:kana_kit/kana_kit.dart';
import 'package:kuromoji/kuromoji.dart';
// ignore: implementation_imports
import 'package:kuromoji/src/tokenizer.dart';

class KokoroOnnxDatasource implements TtsRepository {
  final String voice;
  final double speed;
  final String modelName;
  final AudioPlayer _audioPlayer = AudioPlayer();
  final _kanaKit = const KanaKit();

  OrtSession? _session;
  final _ort = OnnxRuntime();

  Map<String, int>? _tokenMap;
  bool _isTokensLoaded = false;

  // Kuromoji instance for Kanji to Kana conversion
  static Tokenizer? _tokenizer;
  bool _isAnalyzerLoading = false;

  KokoroOnnxDatasource({
    required this.voice,
    required this.speed,
    required this.modelName,
  });

  Future<void> _initSession() async {
    try {
      if (_session != null) return;

      final dir = await getApplicationDocumentsDirectory();
      final modelPath = '${dir.path}/kokoro/$modelName';

      debugPrint("KOKORO INIT: Checking model at $modelPath");
      if (!File(modelPath).existsSync()) {
        debugPrint("KOKORO INIT ERROR: Model file NOT FOUND");
        throw Exception("Model file not found at $modelPath");
      }

      debugPrint("KOKORO INIT: Creating ONNX Session...");
      _session = await _ort.createSession(modelPath);
      debugPrint("KOKORO INIT: Session created successfully");
    } catch (e) {
      debugPrint("KOKORO INIT CRITICAL ERROR: $e");
      rethrow;
    }
  }

  Future<void> _initAnalyzer() async {
    if (_tokenizer != null || _isAnalyzerLoading) return;
    _isAnalyzerLoading = true;
    try {
      debugPrint(
        "KOKORO ANALYZER: Initializing Kuromoji (this may take a few seconds)...",
      );
      _tokenizer = await TokenizerBuilder().build();
      debugPrint("KOKORO ANALYZER: Kuromoji initialized successfully");
    } catch (e) {
      debugPrint("KOKORO ANALYZER ERROR: Failed to init Kuromoji: $e");
    } finally {
      _isAnalyzerLoading = false;
    }
  }

  Future<void> _loadTokens() async {
    if (_isTokensLoaded) return;
    try {
      final dir = await getApplicationDocumentsDirectory();
      final tPath = '${dir.path}/kokoro/tokenizer.json';
      final tokenFile = File(tPath);

      debugPrint("KOKORO TOKENS: Checking tokenizer.json at $tPath");
      if (!tokenFile.existsSync()) {
        debugPrint(
          "KOKORO TOKENS: tokenizer.json NOT FOUND. Attempting auto-download...",
        );
        await KokoroAssetsManager.downloadFile(
          url:
              'https://huggingface.co/onnx-community/Kokoro-82M-v1.0-ONNX/resolve/main/tokenizer.json',
          savePath: tPath,
        );
        debugPrint("KOKORO TOKENS: Auto-download completed");
      }

      if (!tokenFile.existsSync()) {
        debugPrint("KOKORO TOKENS ERROR: tokenizer.json still missing");
        return;
      }

      final content = await tokenFile.readAsString();
      final Map<String, dynamic> data = jsonDecode(content);
      final vocab = data['model']?['vocab'] as Map<String, dynamic>?;

      if (vocab != null) {
        final map = <String, int>{};
        vocab.forEach((key, value) {
          if (value is int) map[key] = value;
        });
        _tokenMap = map;
        _isTokensLoaded = true;
        debugPrint(
          "KOKORO TOKENS: Successfully loaded ${map.length} tokens from vocab",
        );
      }
    } catch (e) {
      debugPrint("KOKORO TOKENS CRITICAL ERROR: $e");
    }
  }

  static const Map<String, String> _combinedKanaMap = {
    'きゃ': 'kja',
    'きゅ': 'kju',
    'きょ': 'kjo',
    'しゃ': 'ʃa',
    'しゅ': 'ʃu',
    'しょ': 'ʃo',
    'ちゃ': 't͡ɕa',
    'ちゅ': 't͡ɕu',
    'ちょ': 't͡ɕo',
    'にゃ': 'nja',
    'にゅ': 'nju',
    'にょ': 'njo',
    'ひゃ': 'ça',
    'ひゅ': 'çu',
    'ひょ': 'ço',
    'みゃ': 'mja',
    'みゅ': 'mju',
    'みょ': 'mjo',
    'りゃ': 'ɾja',
    'りゅ': 'ɾju',
    'りょ': 'ɾjo',
    'ぎゃ': 'ɡja',
    'ぎゅ': 'ɡju',
    'ぎょ': 'ɡjo',
    'じゃ': 'd͡ʑa',
    'じゅ': 'd͡ʑu',
    'じょ': 'd͡ʑo',
    'びゃ': 'bja',
    'びゅ': 'bju',
    'びょ': 'bjo',
    'ぴゃ': 'pja',
    'ぴゅ': 'pju',
    'ぴょ': 'pjo',
  };

  static const Map<String, String> _japaneseIpaMap = {
    'あ': 'a',
    'い': 'i',
    'う': 'u',
    'え': 'e',
    'お': 'o',
    'か': 'ka',
    'き': 'ki',
    'く': 'ku',
    'け': 'ke',
    'こ': 'ko',
    'さ': 'sa',
    'し': 'ʃi',
    'す': 'su',
    'せ': 'se',
    'そ': 'so',
    'た': 'ta',
    'ち': 't͡ɕi',
    'つ': 'tsu',
    'て': 'te',
    'と': 'to',
    'な': 'na',
    'に': 'ni',
    'ぬ': 'nu',
    'ね': 'ne',
    'の': 'no',
    'は': 'ha',
    'ひ': 'çi',
    'ふ': 'ɸu',
    'へ': 'he',
    'ほ': 'ho',
    'ま': 'ma',
    'み': 'mi',
    'む': 'mu',
    'め': 'me',
    'も': 'mo',
    'や': 'ja',
    'ゆ': 'ju',
    'よ': 'jo',
    'ら': 'ɾa',
    'り': 'ɾi',
    'る': 'ɾu',
    'れ': 'ɾe',
    'ろ': 'ɾo',
    'わ': 'wa',
    'を': 'o',
    'ん': 'n',
    'が': 'ɡa',
    'ぎ': 'ɡi',
    'ぐ': 'ɡu',
    'げ': 'ɡe',
    'ご': 'ɡo',
    'ざ': 'za',
    'じ': 'd͡ʑi',
    'ず': 'zu',
    'ぜ': 'ze',
    'ぞ': 'zo',
    'だ': 'da',
    'ぢ': 'd͡ʑi',
    'づ': 'zu',
    'で': 'de',
    'ど': 'do',
    'ば': 'ba',
    'び': 'bi',
    'ぶ': 'bu',
    'べ': 'be',
    'ぼ': 'bo',
    'ぱ': 'pa',
    'ぴ': 'pi',
    'ぷ': 'pu',
    'ぺ': 'pe',
    'ぽ': 'po',
    'っ': 'Q',
    'ー': 'ː',
  };

  Future<List<int>> _textToTokens(String text) async {
    // 1. Support Furigana format: [漢字](かんじ) -> かんじ
    String processed = text.replaceAllMapped(
      RegExp(r'\[([^\]]+)\]\(([^\)]+)\)'),
      (match) {
        return match.group(2) ?? "";
      },
    );

    // 2. Morphological Analysis for Kanji -> Kana
    String reading = "";
    if (_tokenizer != null) {
      try {
        final tokens = _tokenizer!.tokenize(processed);
        for (var t in tokens) {
          // kuromoji provides reading in Katakana for Kanji.
          // Fallback to surface if reading is null (for symbols, hiragana, etc.)
          final String s = t['surface_form'] ?? t['surface'] ?? "";
          final String? r = t['reading'];
          reading += r ?? s;
        }
      } catch (e) {
        debugPrint("KOKORO TOKENIZE ERROR: Kuromoji failed: $e");
        reading = processed;
      }
    } else {
      reading = processed;
    }

    // 3. Convert to Hiragana (KuroMoji gives Katakana reading)
    String hiragana = _kanaKit.toHiragana(reading);
    // Strip non-kana characters (punctuation, brackets, etc.)
    final kanaOnly = hiragana.replaceAll(RegExp(r'[^ぁ-ゖー\s]'), '');

    // 4. Convert Hiragana to IPA Phonemes (check 2-char combos first)
    String ipa = "";
    int i = 0;
    while (i < kanaOnly.length) {
      if (i + 1 < kanaOnly.length) {
        final two = kanaOnly.substring(i, i + 2);
        if (_combinedKanaMap.containsKey(two)) {
          ipa += _combinedKanaMap[two]!;
          i += 2;
          continue;
        }
      }
      final char = kanaOnly[i];
      ipa += _japaneseIpaMap[char] ?? char;
      i++;
    }

    debugPrint("KOKORO TOKENIZE: Input='$text' -> IPA='$ipa'");

    // 5. Map IPA to Vocab IDs
    final result = <int>[0]; // Start ($)
    int skippedCount = 0;

    for (var i = 0; i < ipa.length; i++) {
      final char = ipa[i];
      if (char == ' ') {
        result.add(16);
        continue;
      }

      if (_tokenMap != null && _tokenMap!.containsKey(char)) {
        result.add(_tokenMap![char]!);
      } else {
        skippedCount++;
      }
    }

    result.add(0); // End ($)
    debugPrint(
      "KOKORO TOKENIZE: Generated ${result.length} tokens (Skipped $skippedCount chars)",
    );
    return result;
  }

  @override
  Future<void> speak(String text, {String voice = 'jf_alpha', bool smooth = false}) async {
    try {
      debugPrint(
        "KOKORO SPEAK: Request received for '$text' with voice '$voice', speed $speed",
      );
      await _initSession();
      await _loadTokens();
      await _initAnalyzer(); // lazy init

      if (_session == null) {
        debugPrint("KOKORO SPEAK ERROR: Session is NULL");
        return;
      }

      final List<int> tokens = await _textToTokens(text);

      if (tokens.length <= 2) {
        debugPrint("KOKORO SPEAK ERROR: No valid tokens generated for '$text'");
        return;
      }

      // 2. Prepare Inputs
      final dir = await getApplicationDocumentsDirectory();
      final vPath = '${dir.path}/kokoro/$voice.bin';
      final voiceFile = File(vPath);

      debugPrint("KOKORO SPEAK: Loading voice weights from $vPath");
      if (!voiceFile.existsSync()) {
        debugPrint(
          "KOKORO SPEAK ERROR: Voice file NOT FOUND at $vPath. Falling back to jf_alpha.bin",
        );
      }

      final voiceData = await voiceFile.readAsBytes();
      var styleVector = Float32List.view(voiceData.buffer);
      if (styleVector.length > 256) {
        styleVector = styleVector.sublist(0, 256);
      }

      final inputs = {
        'input_ids': await OrtValue.fromList(Int64List.fromList(tokens), [
          1,
          tokens.length,
        ]),
        'style': await OrtValue.fromList(styleVector, [1, 256]),
        'speed': await OrtValue.fromList(Float32List.fromList([speed]), [1]),
      };

      debugPrint("KOKORO SPEAK: Running ONNX Inference...");
      final startTime = DateTime.now();
      final outputs = await _session!.run(inputs);
      final duration = DateTime.now().difference(startTime);
      debugPrint(
        "KOKORO SPEAK: Inference completed in ${duration.inMilliseconds}ms",
      );

      final outputName = _session!.outputNames[0];
      final rawOutput = outputs[outputName];
      final audioDataList = await rawOutput?.asList();

      List<double>? samples;
      if (audioDataList is List<double>) {
        samples = audioDataList;
      } else if (audioDataList is List && audioDataList.isNotEmpty) {
        dynamic current = audioDataList;
        while (current is List && current.isNotEmpty && current[0] is List) {
          current = current[0];
        }
        if (current is List) {
          samples = current.map((e) => (e as num).toDouble()).toList();
        }
      }

      if (samples != null && samples.isNotEmpty) {
        debugPrint("KOKORO SPEAK: Generated ${samples.length} audio samples.");
        await _playAudio(samples);
      }

      // Cleanup
      for (var tensor in inputs.values) {
        tensor.dispose();
      }
      for (var tensor in outputs.values) {
        tensor.dispose();
      }
    } catch (e) {
      debugPrint("KOKORO SPEAK CRITICAL ERROR: $e");
      rethrow;
    }
  }

  Future<void> _playAudio(List<double> samples) async {
    try {
      final int16Data = Int16List(samples.length);
      for (int i = 0; i < samples.length; i++) {
        double s = samples[i];
        if (s > 1.0) s = 1.0;
        if (s < -1.0) s = -1.0;
        int16Data[i] = (s * 32767).toInt();
      }

      final wavHeader = _createWavHeader(int16Data.lengthInBytes, 24000);
      final wavBytes = BytesBuilder()
        ..add(wavHeader)
        ..add(int16Data.buffer.asUint8List());

      final completer = Completer<void>();
      final sub = _audioPlayer.onPlayerComplete.listen(
        (_) { if (!completer.isCompleted) completer.complete(); },
      );
      try {
        await _audioPlayer.play(BytesSource(wavBytes.toBytes()));
        await completer.future.timeout(const Duration(seconds: 30));
      } finally {
        await sub.cancel();
      }
    } catch (e) {
      debugPrint("KOKORO AUDIO ERROR: $e");
    }
  }

  Uint8List _createWavHeader(int dataLength, int sampleRate) {
    final ByteData header = ByteData(44);
    header.setUint8(0, 0x52); // R
    header.setUint8(1, 0x49); // I
    header.setUint8(2, 0x46); // F
    header.setUint8(3, 0x46); // F
    header.setUint32(4, 36 + dataLength, Endian.little);
    header.setUint8(8, 0x57); // W
    header.setUint8(9, 0x41); // A
    header.setUint8(10, 0x56); // V
    header.setUint8(11, 0x45); // E
    header.setUint8(12, 0x66); // f
    header.setUint8(13, 0x6D); // m
    header.setUint8(14, 0x74); // t
    header.setUint8(15, 0x20);
    header.setUint32(16, 16, Endian.little);
    header.setUint16(20, 1, Endian.little);
    header.setUint16(22, 1, Endian.little);
    header.setUint32(24, sampleRate, Endian.little);
    header.setUint32(28, sampleRate * 2, Endian.little);
    header.setUint16(32, 2, Endian.little);
    header.setUint16(34, 16, Endian.little);
    header.setUint8(36, 0x64); // d
    header.setUint8(37, 0x61); // a
    header.setUint8(38, 0x74); // t
    header.setUint8(39, 0x61); // a
    header.setUint32(40, dataLength, Endian.little);
    return header.buffer.asUint8List();
  }

  @override
  Future<void> stop() async {
    await _audioPlayer.stop();
  }

  @override
  Future<bool> isModelReady() async {
    return KokoroAssetsManager.isModelReady(modelName);
  }

  @override
  Future<void> downloadModel() async {
    await KokoroAssetsManager.downloadModel(modelName);
  }

  Future<void> close() async {
    await _session?.close();
  }
}

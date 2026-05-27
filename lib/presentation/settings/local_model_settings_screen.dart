import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_japan_tools/domain/models/settings/settings_model.dart';
import 'package:my_japan_tools/domain/repositories/settings/settings_repository.dart';
import 'package:my_japan_tools/infrastructure/services/kokoro_assets_manager.dart';
import 'package:my_japan_tools/infrastructure/services/cosyvoice_assets_manager.dart';
import 'package:my_japan_tools/domain/repositories/tts/tts_repository.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/presentation/settings/widgets/tts_model_settings_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

@RoutePage()
class LocalModelSettingsScreen extends StatefulWidget {
  const LocalModelSettingsScreen({super.key});

  @override
  State<LocalModelSettingsScreen> createState() => _LocalModelSettingsScreenState();
}

class _LocalModelSettingsScreenState extends State<LocalModelSettingsScreen> {
  late final SettingsRepository _settingsRepo;
  SettingsModel? _settings;

  final TextEditingController _kokoroUrlController = TextEditingController();

  // TTS Engine state
  String _ttsEngine = 'kokoro';

  // Kokoro state
  String _kokoroVoice = 'jf_alpha';
  String _kokoroModel = 'model_quantized.onnx';
  double _kokoroSpeed = 1.0;
  bool _isTestingKokoro = false;
  bool? _kokoroReachable;

  // Kokoro assets
  Map<String, bool> _voiceStatus = {};
  bool _modelReady = false;
  double _modelStorageMB = 0;
  final Map<String, double> _downloadProgress = {};
  bool _isDownloadingAll = false;
  bool _isTestingVoice = false;

  @override
  void initState() {
    super.initState();
    _settingsRepo = inject<SettingsRepository>();
    _loadSettings();
    _loadStatus();
  }

  @override
  void dispose() {
    _kokoroUrlController.dispose();
    super.dispose();
  }

  Future<void> _loadSettings() async {
    final settings = await _settingsRepo.getSettings();
    setState(() {
      _settings = settings;
      _ttsEngine = settings.ttsEngine;
      _kokoroVoice = settings.kokoroVoice;
      _kokoroModel = settings.kokoroModel;
      _kokoroSpeed = settings.kokoroSpeed;
      _kokoroUrlController.text = settings.kokoroApiUrl;
    });
  }

  Future<void> _loadStatus() async {
    if (_settings?.ttsEngine == 'cosyvoice') {
      await CosyVoiceAssetsManager.auditAssets();
      final status = await CosyVoiceAssetsManager.getAllStatus();
      final modelReady = await CosyVoiceAssetsManager.isEngineReady();
      final storageMB = await CosyVoiceAssetsManager.totalStorageUsedMB();
      if (mounted) {
        setState(() {
          _voiceStatus = status;
          _modelReady = modelReady;
          _modelStorageMB = storageMB;
        });
      }
    } else {
      final status = await KokoroAssetsManager.getAllVoiceStatus();
      final modelReady = await KokoroAssetsManager.isModelReady(_kokoroModel);
      final storageMB = await KokoroAssetsManager.totalStorageUsedMB();
      if (mounted) {
        setState(() {
          _voiceStatus = status;
          _modelReady = modelReady;
          _modelStorageMB = storageMB;
        });
      }
    }
  }

  Future<void> _saveSettings() async {
    if (_settings == null) return;

    final newSettings = _settings!.copyWith(
      ttsEngine: _ttsEngine,
      kokoroApiUrl: _kokoroUrlController.text.trim(),
      kokoroVoice: _kokoroVoice,
      kokoroModel: _kokoroModel,
      kokoroSpeed: _kokoroSpeed,
    );

    debugPrint("SETTINGS: Saving engine = $_ttsEngine");
    await _settingsRepo.saveSettings(newSettings);
    setState(() => _settings = newSettings);
  }

  Future<void> _testKokoroConnection() async {
    final url = _kokoroUrlController.text.trim();
    if (url.isEmpty) return;
    setState(() => _isTestingKokoro = true);
    try {
      final res = await http.get(Uri.parse('$url/v1/models')).timeout(const Duration(seconds: 5));
      setState(() {
        _kokoroReachable = res.statusCode == 200;
        _isTestingKokoro = false;
      });
    } catch (_) {
      setState(() {
        _kokoroReachable = false;
        _isTestingKokoro = false;
      });
    }
  }

  Future<void> _downloadAllAssets() async {
    setState(() => _isDownloadingAll = true);
    if (_ttsEngine == 'cosyvoice') {
      await CosyVoiceAssetsManager.downloadAll(
        onProgress: (key, p) {
          if (mounted) setState(() => _downloadProgress[key] = p);
        },
        onError: (e) => _showError(e),
      );
    } else {
      if (!_modelReady) {
        await KokoroAssetsManager.downloadModel(
          _kokoroModel,
          onProgress: (p, l) {
            if (mounted) setState(() => _downloadProgress['__model__'] = p);
          },
          onError: (e) => _showError('Model error: $e'),
        );
      }
      for (final v in KokoroAssetsManager.allVoices) {
        if (_voiceStatus[v] == true) continue;
        await KokoroAssetsManager.downloadVoice(
          v,
          onProgress: (p) {
            if (mounted) setState(() => _downloadProgress[v] = p);
          },
          onError: (e) => _showError('$v error: $e'),
        );
      }
    }
    await _loadStatus();
    if (mounted) setState(() => _isDownloadingAll = false);
  }

  Future<void> _testVoice() async {
    setState(() => _isTestingVoice = true);
    final tts = inject<TtsRepository>();
    const text = "こんにちは、私の名前はユキです。よろしくお願いします。";
    try {
      await tts.speak(text, smooth: true);
    } catch (e) {
      _showError("Test failed: $e");
    } finally {
      if (mounted) setState(() => _isTestingVoice = false);
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: Style().latin(fontSize: 12, color: Colors.white)),
        backgroundColor: AppColors.coral,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  TtsModelSettingsCard(
                    urlController: _kokoroUrlController,
                    currentEngine: _ttsEngine,
                    currentVoice: _kokoroVoice,
                    currentModel: _kokoroModel,
                    currentSpeed: _kokoroSpeed,
                    isReachable: _kokoroReachable,
                    isTesting: _isTestingKokoro,
                    isTestingVoice: _isTestingVoice,
                    isDownloadingAll: _isDownloadingAll,
                    voiceStatus: _voiceStatus,
                    modelReady: _modelReady,
                    modelStorageMB: _modelStorageMB,
                    downloadProgress: _downloadProgress,
                    onTestConnection: _testKokoroConnection,
                    onEngineChanged: (e) {
                      setState(() => _ttsEngine = e);
                      _saveSettings();
                    },
                    onVoiceChanged: (v) {
                      setState(() => _kokoroVoice = v);
                      _saveSettings();
                    },
                    onModelChanged: (m) {
                      setState(() => _kokoroModel = m);
                      _saveSettings();
                      _loadStatus();
                    },
                    onSpeedChanged: (s) => setState(() => _kokoroSpeed = s),
                    onSpeedChangeEnd: (_) => _saveSettings(),
                    onDownloadAll: _downloadAllAssets,
                    onTestVoice: _testVoice,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppIconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            onPressed: () => context.router.back(),
          ),
          Column(
            children: [
              Text(
                "OFFLINE ASSETS",
                style: Style().latin(
                  fontSize: 10,
                  color: AppColors.textMuted,
                  letterSpacing: 1,
                ),
              ),
              Text(
                "Local Models",
                style: Style().latin(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(width: 40), // Placeholder to balance back button
        ],
      ),
    );
  }
}

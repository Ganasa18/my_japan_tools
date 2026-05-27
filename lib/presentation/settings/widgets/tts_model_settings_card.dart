import 'package:flutter/material.dart';
import 'package:my_japan_tools/config/app_config.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'parts/tts_asset_section.dart';
import 'parts/tts_cosyvoice_config.dart';
import 'parts/tts_engine_selector.dart';
import 'parts/tts_kokoro_config.dart';
import 'parts/tts_model_header.dart';

class TtsModelSettingsCard extends StatelessWidget {
  final TextEditingController urlController;
  final String currentEngine; // "kokoro", "cosyvoice", "system"
  final String currentVoice;
  final String currentModel;
  final double currentSpeed;
  final bool? isReachable;
  final bool isTesting;
  final bool isDownloadingAll;
  final Map<String, bool> voiceStatus;
  final bool modelReady;
  final double modelStorageMB;
  final Map<String, double> downloadProgress;
  final bool isTestingVoice;
  final VoidCallback onTestConnection;
  final Function(String) onEngineChanged;
  final Function(String) onVoiceChanged;
  final Function(String) onModelChanged;
  final Function(double) onSpeedChanged;
  final Function(double) onSpeedChangeEnd;
  final VoidCallback onDownloadAll;
  final VoidCallback onTestVoice;

  const TtsModelSettingsCard({
    super.key,
    required this.urlController,
    this.currentEngine = 'kokoro',
    required this.currentVoice,
    required this.currentModel,
    required this.currentSpeed,
    required this.isReachable,
    required this.isTesting,
    required this.isDownloadingAll,
    required this.voiceStatus,
    required this.modelReady,
    required this.modelStorageMB,
    required this.downloadProgress,
    required this.isTestingVoice,
    required this.onTestConnection,
    required this.onEngineChanged,
    required this.onVoiceChanged,
    required this.onModelChanged,
    required this.onSpeedChanged,
    required this.onSpeedChangeEnd,
    required this.onDownloadAll,
    required this.onTestVoice,
  });

  @override
  Widget build(BuildContext context) {
    final isConfigured = currentEngine == 'kokoro' && urlController.text.trim().isNotEmpty;

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TtsModelHeader(isReachable: isReachable, isConfigured: isConfigured),
          const SizedBox(height: 16),
          TtsEngineSelector(
            currentEngine: currentEngine,
            onEngineChanged: onEngineChanged,
          ),
          const SizedBox(height: 16),
          const Divider(color: AppColors.line),
          const SizedBox(height: 16),
          if (currentEngine == 'kokoro') ...[
            TtsKokoroConfig(
              urlController: urlController,
              currentVoice: currentVoice,
              currentModel: currentModel,
              currentSpeed: currentSpeed,
              isTesting: isTesting,
              onTestConnection: onTestConnection,
              onVoiceChanged: onVoiceChanged,
              onModelChanged: onModelChanged,
              onSpeedChanged: onSpeedChanged,
              onSpeedChangeEnd: onSpeedChangeEnd,
            ),
          ] else if (currentEngine == 'cosyvoice') ...[
            TtsCosyVoiceConfig(
              currentSpeed: currentSpeed,
              onSpeedChanged: onSpeedChanged,
              onSpeedChangeEnd: onSpeedChangeEnd,
            ),
          ],
          if (currentEngine != 'system') ...[
            const SizedBox(height: 16),
            const Divider(color: AppColors.line),
            const SizedBox(height: 12),
            TtsAssetSection(
              currentEngine: currentEngine,
              modelReady: modelReady,
              modelStorageMB: modelStorageMB,
              isDownloadingAll: isDownloadingAll,
              currentModel: currentModel,
              voiceStatus: voiceStatus,
              downloadProgress: downloadProgress,
              onDownloadAll: onDownloadAll,
            ),
            const SizedBox(height: 16),
            _buildTestButton(),
            const SizedBox(height: 12),
          ],
          TtsFallbackInfo(
            isConfigured: isConfigured,
            currentEngine: currentEngine,
          ),
        ],
      ),
    );
  }

  Widget _buildTestButton() {
    final isReady =
        modelReady &&
        (voiceStatus.values.isNotEmpty && voiceStatus.values.every((v) => v));

    return InkWell(
      onTap: isReady && !isTestingVoice ? onTestVoice : null,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isReady ? AppColors.blue : AppColors.surfaceHi,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isReady ? AppColors.blue : AppColors.line),
          boxShadow:
              isReady
                  ? [
                    BoxShadow(
                      color: AppColors.blue.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                  : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isTestingVoice)
              SizedBox(
                width: AppSetting.setFontSize(35),
                height: AppSetting.setFontSize(35),
                child: const CircularProgressIndicator(
                  color: AppColors.bg,
                  strokeWidth: 2.5,
                ),
              )
            else
              Icon(
                Icons.play_circle_filled_rounded,
                color: isReady ? AppColors.bg : AppColors.textDim,
                size: AppSetting.setFontSize(35),
              ),
            const SizedBox(width: 10),
            Text(
              isTestingVoice ? "Generating..." : "Test Voice Sample",
              style: Style().latin(
                fontSize: AppSetting.setFontSize(35),
                fontWeight: FontWeight.bold,
                color: isReady ? AppColors.bg : AppColors.textDim,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

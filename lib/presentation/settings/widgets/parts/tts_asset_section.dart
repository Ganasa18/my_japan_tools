// import 'dart:io';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/infrastructure/services/kokoro_assets_manager.dart';
// import 'package:my_japan_tools/infrastructure/services/cosyvoice_assets_manager.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class TtsAssetSection extends StatelessWidget {
  final String currentEngine;
  final bool modelReady;
  final double modelStorageMB;
  final bool isDownloadingAll;
  final String currentModel;
  final Map<String, bool> voiceStatus;
  final Map<String, double> downloadProgress;
  final VoidCallback onDownloadAll;

  const TtsAssetSection({
    super.key,
    this.currentEngine = 'kokoro',
    required this.modelReady,
    required this.modelStorageMB,
    required this.isDownloadingAll,
    required this.currentModel,
    required this.voiceStatus,
    required this.downloadProgress,
    required this.onDownloadAll,
  });

  @override
  Widget build(BuildContext context) {
    if (currentEngine == 'cosyvoice') {
      return _buildCosyVoiceSection();
    }
    return _buildKokoroSection();
  }

  Widget _buildKokoroSection() {
    String modelLabel = currentModel.replaceAll('.onnx', '');
    String modelSize = "~85 MB";
    if (currentModel.contains('fp16')) modelSize = "~163 MB";
    if (currentModel == 'model.onnx') modelSize = "~326 MB";
    if (currentModel.contains('q8f16')) modelSize = "~86 MB";

    return Column(
      children: [
        _buildSectionHeader(),
        const SizedBox(height: 12),
        _buildAssetRow(
          label: "Engine: $modelLabel",
          sublabel: "ONNX Runtime Model ($modelSize)",
          isReady: modelReady,
          progress: downloadProgress['__model__'],
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Voice Assets (Suara)",
            style: Style().latin(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: AppColors.textDim,
            ),
          ),
        ),
        const SizedBox(height: 8),
        ...KokoroAssetsManager.allVoices.map(
          (v) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: _buildAssetRow(
              label: "Voice: $v",
              sublabel: v == 'jf_alpha'
                  ? "⭐ Master Voice (Recommended)"
                  : "Optional Voice Weights",
              isReady: voiceStatus[v] ?? false,
              progress: downloadProgress[v],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCosyVoiceSection() {
    return Column(
      children: [
        _buildSectionHeader(),
        const SizedBox(height: 12),
        _buildAssetRow(
          label: "Text Embedding",
          sublabel: "Vector Dictionary (~545 MB)",
          isReady: voiceStatus['text_embedding'] ?? false,
          progress: downloadProgress['text_embedding'],
        ),
        const SizedBox(height: 8),
        _buildAssetRow(
          label: "LLM Initializer",
          sublabel: "Initial Context (~358 MB)",
          isReady: voiceStatus['llm_initial'] ?? false,
          progress: downloadProgress['llm_initial'],
        ),
        const SizedBox(height: 8),
        _buildAssetRow(
          label: "LLM Decoder",
          sublabel: "Autoregressive Engine (~717 MB)",
          isReady: voiceStatus['llm_decode'] ?? false,
          progress: downloadProgress['llm_decode'],
        ),
        const SizedBox(height: 8),
        _buildAssetRow(
          label: "Flow Decoder",
          sublabel: "Acoustic Estimator (~664 MB)",
          isReady: voiceStatus['flow'] ?? false,
          progress: downloadProgress['flow'],
        ),
        const SizedBox(height: 8),
        _buildAssetRow(
          label: "Flow Embedding",
          sublabel: "Flow Token Map (~545 MB)",
          isReady: voiceStatus['flow_embedding'] ?? false,
          progress: downloadProgress['flow_embedding'],
        ),
        const SizedBox(height: 8),
        _buildAssetRow(
          label: "Pitch Predictor (F0)",
          sublabel: "Intonation Engine (~68 MB)",
          isReady: voiceStatus['hift_f0'] ?? false,
          progress: downloadProgress['hift_f0'],
        ),
        const SizedBox(height: 8),
        _buildAssetRow(
          label: "Hift Vocoder",
          sublabel: "Neural Audio Synthesis (~70 MB)",
          isReady: voiceStatus['hift'] ?? false,
          progress: downloadProgress['hift'],
        ),
        const SizedBox(height: 8),
        _buildAssetRow(
          label: "Speech Tokenizer",
          sublabel: "VQ-VAE Speech Encoder (~969 MB)",
          isReady: voiceStatus['speech_tokenizer'] ?? false,
          progress: downloadProgress['speech_tokenizer'],
        ),
        const SizedBox(height: 8),
        _buildAssetRow(
          label: "Speaker Identity",
          sublabel: "Campplus Embedding (~28 MB)",
          isReady: voiceStatus['speaker_embedding'] ?? false,
          progress: downloadProgress['speaker_embedding'],
        ),
        const SizedBox(height: 8),
        _buildAssetRow(
          label: "Vocab Metadata",
          sublabel: "Qwen2 Vocabulary (~1.5 MB)",
          isReady: voiceStatus['vocab'] ?? false,
          progress: downloadProgress['vocab'],
        ),
        const SizedBox(height: 8),
        _buildAssetRow(
          label: "Tokenizer Config",
          sublabel: "NLP Config (~1 MB)",
          isReady: voiceStatus['tokenizer_config'] ?? false,
          progress: downloadProgress['tokenizer_config'],
        ),
        const SizedBox(height: 8),
        _buildAssetRow(
          label: "NLP Merges",
          sublabel: "BPE Merges (~2 MB)",
          isReady: voiceStatus['merges'] ?? false,
          progress: downloadProgress['merges'],
        ),
      ],
    );
  }

  Widget _buildSectionHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "On-Device Assets Status",
              style: Style().latin(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: AppColors.textMuted,
              ),
            ),
            Text(
              modelReady
                  ? "Engine siap · ${modelStorageMB.toStringAsFixed(1)} MB used"
                  : "Engine belum lengkap",
              style: Style().latin(
                fontSize: 10,
                color: modelReady ? AppColors.mint : AppColors.textDim,
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: isDownloadingAll ? null : onDownloadAll,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isDownloadingAll
                  ? AppColors.surfaceHi
                  : AppColors.mint.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.mint.withValues(alpha: 0.4)),
            ),
            child: isDownloadingAll
                ? const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.mint,
                    ),
                  )
                : Text(
                    modelReady && voiceStatus.values.every((v) => v)
                        ? "Re-download"
                        : "Download All Assets",
                    style: Style().latin(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: AppColors.mint,
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildAssetRow({
    required String label,
    required String sublabel,
    required bool isReady,
    double? progress,
  }) {
    return Row(
      children: [
        Icon(
          isReady
              ? Icons.check_circle_rounded
              : Icons.radio_button_unchecked_rounded,
          size: 16,
          color: isReady ? AppColors.mint : AppColors.textDim,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Style().latin(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              if (sublabel.isNotEmpty)
                Text(
                  sublabel,
                  style: Style().latin(fontSize: 9, color: AppColors.textDim),
                ),
              if (progress != null && !isReady) ...[
                const SizedBox(height: 6),
                Stack(
                  children: [
                    Container(
                      height: 6,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceHi,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    FractionallySizedBox(
                      widthFactor: progress.clamp(0.0, 1.0),
                      child: Container(
                        height: 6,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [AppColors.mint, AppColors.blue],
                          ),
                          borderRadius: BorderRadius.circular(3),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.mint.withValues(alpha: 0.3),
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  "${(progress * 100).toStringAsFixed(0)}%",
                  style: Style().latin(
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                    color: AppColors.mint,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

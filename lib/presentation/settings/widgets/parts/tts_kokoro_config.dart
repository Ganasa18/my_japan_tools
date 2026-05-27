import 'package:flutter/material.dart';
import 'package:my_japan_tools/infrastructure/services/kokoro_assets_manager.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class TtsKokoroConfig extends StatelessWidget {
  final TextEditingController urlController;
  final String currentVoice;
  final String currentModel;
  final double currentSpeed;
  final bool isTesting;
  final VoidCallback onTestConnection;
  final Function(String) onVoiceChanged;
  final Function(String) onModelChanged;
  final Function(double) onSpeedChanged;
  final Function(double) onSpeedChangeEnd;

  const TtsKokoroConfig({
    super.key,
    required this.urlController,
    required this.currentVoice,
    required this.currentModel,
    required this.currentSpeed,
    required this.isTesting,
    required this.onTestConnection,
    required this.onVoiceChanged,
    required this.onModelChanged,
    required this.onSpeedChanged,
    required this.onSpeedChangeEnd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildUrlInput(),
        const SizedBox(height: 16),
        _buildModelPicker(),
        const SizedBox(height: 16),
        _buildVoicePicker(),
        const SizedBox(height: 16),
        _buildSpeedSlider(),
      ],
    );
  }

  Widget _buildUrlInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "URL Server Kokoro",
          style: Style().latin(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.line),
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: TextField(
                  controller: urlController,
                  style: Style().latin(fontSize: 12),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: "http://192.168.x.x:8880",
                    hintStyle: TextStyle(color: AppColors.textDim, fontSize: 12),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: isTesting ? null : onTestConnection,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.coral.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.coral.withValues(alpha: 0.3)),
                ),
                child: isTesting
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.coral,
                        ),
                      )
                    : const Icon(Icons.wifi_tethering_rounded, color: AppColors.coral, size: 18),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildModelPicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "ONNX Model Engine (v1.0)",
          style: Style().latin(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.line),
            borderRadius: BorderRadius.circular(10),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: currentModel,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textDim),
              style: Style().latin(fontSize: 12, color: AppColors.text),
              onChanged: (v) {
                if (v != null) onModelChanged(v);
              },
              items: KokoroAssetsManager.modelOptions.map((m) {
                String label = m.replaceAll('.onnx', '').replaceAll('model_', '');
                if (m == 'model_quantized.onnx') label += " (Best Balance)";
                if (m == 'model_q8f16.onnx') label += " (Fastest)";
                if (m == 'model.onnx') label += " (Highest Quality)";
                return DropdownMenuItem(
                  value: m,
                  child: Text(label, style: Style().latin(fontSize: 12)),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVoicePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Karakter Suara",
              style: Style().latin(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: AppColors.textMuted,
              ),
            ),
            Text("★ = Recommended", style: Style().latin(fontSize: 9, color: AppColors.textDim)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.face_retouching_natural_rounded, size: 14, color: AppColors.blue),
            const SizedBox(width: 6),
            Text("Female 女性", style: Style().latin(fontSize: 10, color: AppColors.textMuted)),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildVoiceChip("jf_alpha", recommended: true),
            _buildVoiceChip("jf_gongitsune"),
            _buildVoiceChip("jf_nezumi"),
            _buildVoiceChip("jf_tebukuro"),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Icon(Icons.face_rounded, size: 14, color: AppColors.blue),
            const SizedBox(width: 6),
            Text("Male 男性", style: Style().latin(fontSize: 10, color: AppColors.textMuted)),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildVoiceChip("jm_kumo"),
          ],
        ),
      ],
    );
  }

  Widget _buildVoiceChip(String id, {bool recommended = false}) {
    final active = currentVoice == id;
    return GestureDetector(
      onTap: () => onVoiceChanged(id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.coral.withValues(alpha: 0.12) : AppColors.surfaceLo,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: active ? AppColors.coral : AppColors.line,
            width: active ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (active) const Icon(Icons.check_circle_rounded, size: 12, color: AppColors.coral),
            if (active) const SizedBox(width: 4),
            Text(
              recommended ? "★ $id" : id,
              style: Style().latin(
                fontSize: 12,
                fontWeight: active ? FontWeight.bold : FontWeight.w500,
                color: active ? AppColors.coral : AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpeedSlider() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Kecepatan bicara",
              style: Style().latin(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: AppColors.textMuted,
              ),
            ),
            Text(
              "${currentSpeed.toStringAsFixed(1)}×",
              style: Style().latin(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.coral),
            ),
          ],
        ),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: AppColors.coral,
            inactiveTrackColor: AppColors.surfaceHi,
            thumbColor: AppColors.coral,
            overlayColor: AppColors.coral.withValues(alpha: 0.15),
          ),
          child: Slider(
            value: currentSpeed,
            min: 0.5,
            max: 2.0,
            divisions: 6,
            onChanged: onSpeedChanged,
            onChangeEnd: onSpeedChangeEnd,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("0.5×", style: Style().latin(fontSize: 9, color: AppColors.textMuted)),
            Text("1.0×", style: Style().latin(fontSize: 9, color: AppColors.textMuted)),
            Text("2.0×", style: Style().latin(fontSize: 9, color: AppColors.textMuted)),
          ],
        ),
      ],
    );
  }
}

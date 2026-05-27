import 'dart:math';
import 'package:flutter/material.dart';
import 'package:my_japan_tools/domain/models/quiz/quiz_model.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/config/app_config.dart';
import 'choice_area.dart';

class ListeningArea extends StatefulWidget {
  final QuizModel question;
  final String? selectedAnswer;
  final bool showExplanation;
  final double speed;
  final Function(String) onSelected;
  final Future<void> Function(String) onSpeak;

  const ListeningArea({
    super.key,
    required this.question,
    required this.selectedAnswer,
    required this.showExplanation,
    this.speed = 1.0,
    required this.onSelected,
    required this.onSpeak,
  });

  @override
  State<ListeningArea> createState() => _ListeningAreaState();
}

class _ListeningAreaState extends State<ListeningArea>
    with SingleTickerProviderStateMixin {
  bool _isPlaying = false;
  late AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  Future<void> _handlePlay() async {
    if (_isPlaying) return;
    setState(() => _isPlaying = true);
    _waveController.repeat(reverse: true);

    try {
      await widget.onSpeak(
        widget.question.audioPrompt ?? widget.question.prompt,
      );
    } catch (e) {
      debugPrint("Speech error: $e");
    } finally {
      if (mounted) {
        setState(() => _isPlaying = false);
        _waveController.stop();
        _waveController.reset();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Dengarkan dan pilih jawaban yang benar",
            style: Style().latin(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
          Space.h(24),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              vertical: AppSetting.setHeight(32),
              horizontal: AppSetting.setWidth(24),
            ),
            decoration: BoxDecoration(
              color: AppColors.surfaceLo,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: AppColors.line),
            ),
            child: Column(
              children: [
                _buildAudioOrb(),
                Space.h(24),
                _buildWaveformPlaceholder(),
                Space.h(40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _isPlaying ? "Playing..." : "Tap to Play",
                      style: Style().latin(
                        fontSize: AppSetting.setFontSize(28),
                        fontWeight: FontWeight.bold,
                        color: AppColors.blue.withValues(alpha: 0.7),
                        letterSpacing: 1,
                      ),
                    ),
                    Space.w(12),
                    Text(
                      "•",
                      style: TextStyle(
                        color: AppColors.blue.withValues(alpha: 0.3),
                      ),
                    ),
                    Space.w(12),
                    Text(
                      "x${widget.speed.toStringAsFixed(1)}",
                      style: Style().latin(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.blue.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Space.h(32),
          ChoiceArea(
            question: widget.question,
            selectedAnswer: widget.selectedAnswer,
            showExplanation: widget.showExplanation,
            onSelected: widget.onSelected,
          ),
        ],
      ),
    );
  }

  Widget _buildAudioOrb() {
    return Stack(
      alignment: Alignment.center,
      children: [
        if (_isPlaying)
          AnimatedBuilder(
            animation: _waveController,
            builder: (context, child) {
              return Container(
                width: AppSetting.setWidth(150) + (_waveController.value * 20),
                height: AppSetting.setWidth(150) + (_waveController.value * 20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.blue.withValues(
                    alpha: 0.03 + (_waveController.value * 0.05),
                  ),
                ),
              );
            },
          )
        else
          Container(
            width: AppSetting.setWidth(150),
            height: AppSetting.setWidth(150),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.blue.withValues(alpha: 0.03),
            ),
          ),
        if (_isPlaying)
          AnimatedBuilder(
            animation: _waveController,
            builder: (context, child) {
              return Container(
                width: AppSetting.setWidth(115) + (_waveController.value * 10),
                height: AppSetting.setWidth(115) + (_waveController.value * 10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.blue.withValues(
                    alpha: 0.08 + (_waveController.value * 0.1),
                  ),
                ),
              );
            },
          )
        else
          Container(
            width: AppSetting.setWidth(115),
            height: AppSetting.setWidth(115),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.blue.withValues(alpha: 0.08),
            ),
          ),
        GestureDetector(
          onTap: _handlePlay,
          child: Container(
            width: AppSetting.setWidth(100),
            height: AppSetting.setWidth(100),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.blue,
              boxShadow: [
                BoxShadow(
                  color: AppColors.blue.withValues(
                    alpha: _isPlaying ? 0.6 : 0.3,
                  ),
                  blurRadius: _isPlaying ? 35 : 25,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Icon(
              _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
              color: AppColors.bg,
              size: AppSetting.setWidth(45),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWaveformPlaceholder() {
    final rand = Random(42);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(32, (i) {
        final h = 8 + rand.nextInt(24).toDouble();
        return AnimatedBuilder(
          animation: _waveController,
          builder: (context, child) {
            // Apply a slight phase shift for each bar to create a wave effect
            final phase = i * 0.2;
            final sineValue = _isPlaying
                ? sin((_waveController.value * pi * 4) + phase)
                : 0.0;
            final animatedHeight = h + (sineValue * 8);

            return Container(
              width: AppSetting.setWidth(3.5),
              height: AppSetting.setHeight(animatedHeight.clamp(4.0, 50.0)),
              margin: EdgeInsets.symmetric(
                horizontal: AppSetting.setWidth(2.5),
              ),
              decoration: BoxDecoration(
                color: AppColors.blue.withValues(
                  alpha: _isPlaying
                      ? (i % 5 == 0 ? 0.9 : 0.6)
                      : (i % 5 == 0 ? 0.8 : 0.4),
                ),
                borderRadius: BorderRadius.circular(3),
              ),
            );
          },
        );
      }),
    );
  }
}

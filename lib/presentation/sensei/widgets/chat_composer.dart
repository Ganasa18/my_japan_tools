// lib/presentation/sensei/widgets/chat_composer.dart
import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

class ChatComposer extends StatefulWidget {
  final ValueChanged<String> onSend;
  final VoidCallback? onMicTap;

  const ChatComposer({super.key, required this.onSend, this.onMicTap});

  @override
  State<ChatComposer> createState() => _ChatComposerState();
}

class _ChatComposerState extends State<ChatComposer> {
  final _controller = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final has = _controller.text.trim().isNotEmpty;
      if (has != _hasText) setState(() => _hasText = has);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.onSend(text);
    _controller.clear();
    setState(() => _hasText = false);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 18),
      decoration: const BoxDecoration(
        color: AppColors.surfaceLo,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Helper pills
          const SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _HelperPill(label: 'あ', sub: 'Kana', color: AppColors.mint),
                SizedBox(width: 6),
                _HelperPill(label: 'A', sub: 'ABC', color: AppColors.textMuted),
                SizedBox(width: 6),
                _HelperPill(label: '訳', sub: 'Translate', color: AppColors.blue),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Input row
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              border: Border.all(color: AppColors.line),
              borderRadius: BorderRadius.circular(99),
            ),
            padding: const EdgeInsets.fromLTRB(16, 4, 4, 4),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: Style().latin(fontSize: 14, color: AppColors.text),
                    decoration: InputDecoration(
                      hintText: 'Balas dalam 日本語 atau Indonesia…',
                      hintStyle: Style().latin(
                        fontSize: 14,
                        color: AppColors.textDim,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _send(),
                    maxLines: null,
                  ),
                ),
                // Mic button
                InkWell(
                  onTap: widget.onMicTap,
                  borderRadius: BorderRadius.circular(99),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(shape: BoxShape.circle),
                    child: const Icon(
                      Icons.mic_rounded,
                      size: 20,
                      color: AppColors.coral,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                // Send button
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _hasText ? AppColors.lavender : AppColors.surfaceHi,
                  ),
                  child: InkWell(
                    onTap: _send,
                    borderRadius: BorderRadius.circular(99),
                    child: Icon(
                      Icons.arrow_upward_rounded,
                      size: 18,
                      color: _hasText ? AppColors.bg : AppColors.textDim,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HelperPill extends StatelessWidget {
  final String label;
  final String sub;
  final Color color;

  const _HelperPill({
    required this.label,
    required this.sub,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: Style().jp(fontSize: 13, color: color)),
          const SizedBox(width: 4),
          Text(sub, style: Style().latin(fontSize: 11, color: AppColors.textMuted)),
        ],
      ),
    );
  }
}

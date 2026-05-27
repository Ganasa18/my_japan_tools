import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_cubit.dart';
import 'package:my_japan_tools/bloc/podcast/shadowing_player_state.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:my_japan_tools/presentation/podcast/widgets/shadowing_panel_feedback_row.dart';

class ShadowingTranscriptPanel extends StatefulWidget {
  final ShadowingPlayerState state;
  final PlayerController playerController;
  final RecorderController recorderController;

  const ShadowingTranscriptPanel({
    super.key,
    required this.state,
    required this.playerController,
    required this.recorderController,
  });

  @override
  State<ShadowingTranscriptPanel> createState() =>
      _ShadowingTranscriptPanelState();
}

class _ShadowingTranscriptPanelState extends State<ShadowingTranscriptPanel>
    with SingleTickerProviderStateMixin {
  late AnimationController _blinkCtrl;
  final ScrollController _listCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    _blinkCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _blinkCtrl.dispose();
    _listCtrl.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(ShadowingTranscriptPanel old) {
    super.didUpdateWidget(old);
    if (old.state.currentSegmentIndex != widget.state.currentSegmentIndex) {
      _scrollToIndex(widget.state.currentSegmentIndex);
    }
  }

  void _scrollToIndex(int index) {
    const itemH = 52.0;
    final offset = ((index - 1).clamp(0, double.infinity)) * itemH;
    if (_listCtrl.hasClients) {
      _listCtrl.animateTo(
        offset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  String _fmt(double secs) {
    final m = secs ~/ 60;
    final s = (secs % 60).toInt();
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final seg = state.currentSegment;
    final total = state.segments.length;
    final hasSession = state.lastSession != null &&
        state.lastSession!.sentenceIndex == state.currentSegmentIndex;

    return Expanded(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 8.h),
        child: Column(
          children: [
            // ── Sentence card ──────────────────────────────────────────
            Container(
              decoration: BoxDecoration(
                color: AppColors.drawPad,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 14.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Header row: blinking dot · position · sentence X/N
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FadeTransition(
                        opacity: _blinkCtrl,
                        child: Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: AppColors.coral,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Now · ${_fmt(state.position.inSeconds.toDouble())} · sentence ${state.currentSegmentIndex + 1}/$total',
                        style: Style().latin(
                          fontSize: 17.sp,
                          color: AppColors.textDim,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  if (seg != null) ...[
                    // JP text
                    Text(
                      seg.text,
                      textAlign: TextAlign.center,
                      style: Style().jp(
                        fontSize: 30.sp,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    // Translation
                    Text(
                      seg.translation ?? '',
                      textAlign: TextAlign.center,
                      style: Style().latin(
                        fontSize: 19.sp,
                        color: AppColors.textDim,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Container(height: 1, color: AppColors.line),
                    SizedBox(height: 10.h),
                    // NATIVE waveform row
                    LayoutBuilder(
                      builder: (_, constraints) => _WaveformRow(
                        label: 'NATIVE',
                        color: AppColors.blue,
                        duration: _fmt(seg.endTime - seg.startTime),
                        child: AudioFileWaveforms(
                          playerController: widget.playerController,
                          size: Size(constraints.maxWidth - 80.w, 28.h),
                          waveformType: WaveformType.fitWidth,
                          playerWaveStyle: PlayerWaveStyle(
                            fixedWaveColor: AppColors.blue.withValues(alpha: 0.35),
                            liveWaveColor: AppColors.blue,
                            spacing: 3.5,
                            showSeekLine: false,
                            waveThickness: 2.5,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    // YOU waveform row
                    _WaveformRow(
                      label: 'YOU',
                      color: AppColors.coral,
                      duration: state.isRecording ? 'REC' : '--:--',
                      child: state.isRecording
                          ? LayoutBuilder(
                              builder: (_, c) => AudioWaveforms(
                                recorderController: widget.recorderController,
                                size: Size(c.maxWidth - 80.w, 28.h),
                                waveStyle: WaveStyle(
                                  waveColor: AppColors.coral,
                                  spacing: 3.5,
                                  showMiddleLine: false,
                                  waveThickness: 2.5,
                                ),
                              ),
                            )
                          : _FlatBars(
                              color: hasSession
                                  ? AppColors.coral
                                  : AppColors.coral.withValues(alpha: 0.25),
                              hasData: hasSession,
                            ),
                    ),
                    // Feedback pills
                    if (hasSession) ...[
                      SizedBox(height: 10.h),
                      ShadowingPanelFeedbackRow(state: state),
                    ],
                  ] else
                    const CircularProgressIndicator(color: AppColors.coral),
                ],
              ),
            ),
            SizedBox(height: 8.h),
            // ── Mini transcript list ───────────────────────────────────
            Expanded(
              child: ListView.builder(
                controller: _listCtrl,
                itemCount: state.segments.length,
                itemBuilder: (ctx, i) {
                  final s = state.segments[i];
                  final isCurrent = i == state.currentSegmentIndex;
                  final isPast = i < state.currentSegmentIndex;
                  return GestureDetector(
                    onTap: () =>
                        ctx.read<ShadowingPlayerCubit>().seekToSentence(i),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 10.w, vertical: 7.h),
                      margin: EdgeInsets.only(bottom: 2.h),
                      decoration: BoxDecoration(
                        color: isCurrent
                            ? AppColors.coral.withValues(alpha: 0.10)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 42.w,
                            child: Text(
                              _fmt(s.startTime),
                              style: Style().latin(
                                fontSize: 15.sp,
                                color: isCurrent
                                    ? AppColors.coral
                                    : AppColors.textDim,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              s.text,
                              style: Style().jp(
                                fontSize: 19.sp,
                                color: isPast
                                    ? AppColors.textDim
                                    : isCurrent
                                        ? AppColors.text
                                        : AppColors.text.withValues(alpha: 0.75),
                                fontWeight: isCurrent
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WaveformRow extends StatelessWidget {
  final String label;
  final Color color;
  final String duration;
  final Widget child;

  const _WaveformRow({
    required this.label,
    required this.color,
    required this.duration,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 52.w,
          child: Text(
            label,
            style: Style().latin(
              fontSize: 13.sp,
              color: color,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
        ),
        Expanded(child: child),
        const SizedBox(width: 8),
        Text(
          duration,
          style: Style().latin(fontSize: 15.sp, color: AppColors.textDim),
        ),
      ],
    );
  }
}

class _FlatBars extends StatelessWidget {
  final Color color;
  final bool hasData;

  static final _rng = math.Random(7);
  static final _hs = List.generate(22, (_) => 0.2 + _rng.nextDouble() * 0.8);

  const _FlatBars({required this.color, required this.hasData});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 28.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(22, (i) {
          final h = hasData ? _hs[i] : 0.12;
          return Container(
            width: 2.5,
            height: 28.h * h,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          );
        }),
      ),
    );
  }
}

// lib/presentation/sensei/sensei_voice_screen.dart
// ignore_for_file: prefer_const_constructors

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/bloc/sensei/sensei_chat_cubit.dart';
import 'package:my_japan_tools/bloc/sensei/sensei_chat_state.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/sensei_avatar.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/waveform_bars.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

@RoutePage()
class SenseiVoiceScreen extends StatefulWidget {
  final String scenario;
  final String level;

  const SenseiVoiceScreen({
    super.key,
    @PathParam() required this.scenario,
    @PathParam() required this.level,
  });

  @override
  State<SenseiVoiceScreen> createState() => _SenseiVoiceScreenState();
}

class _SenseiVoiceScreenState extends State<SenseiVoiceScreen>
    with TickerProviderStateMixin {
  late final SenseiChatCubit _cubit;
  late final AnimationController _waveCtrl;
  late final AnimationController _listenPulseCtrl;
  bool _isHolding = false;
  Duration _sessionDuration = Duration.zero;
  late final Stopwatch _stopwatch;
  late final TextEditingController _transcriptController;
  late final FocusNode _transcriptFocusNode;

  @override
  void initState() {
    super.initState();
    _cubit = inject<SenseiChatCubit>();
    _transcriptController = TextEditingController();
    _transcriptFocusNode = FocusNode();
    _transcriptFocusNode.addListener(() {
      if (_transcriptFocusNode.hasFocus) {
        _cubit.updateVoiceTranscript(_transcriptController.text);
      }
    });

    _waveCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat();

    _listenPulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _stopwatch = Stopwatch()..start();
    _updateTimer();
    _cubit.enterVoiceMode();
  }

  void _updateTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() => _sessionDuration = _stopwatch.elapsed);
      _updateTimer();
    });
  }

  @override
  void dispose() {
    _cubit.exitVoiceMode();
    _waveCtrl.dispose();
    _listenPulseCtrl.dispose();
    _stopwatch.stop();
    _transcriptController.dispose();
    _transcriptFocusNode.dispose();
    super.dispose();
  }

  String get _timerText {
    final m = _sessionDuration.inMinutes.toString().padLeft(2, '0');
    final s = (_sessionDuration.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Future<void> _onHoldStart() async {
    HapticFeedback.mediumImpact();
    setState(() => _isHolding = true);
    await _cubit.startVoiceListening();
  }

  Future<void> _onHoldEnd() async {
    HapticFeedback.lightImpact();
    setState(() => _isHolding = false);
    await _cubit.submitVoiceMessage();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: SafeArea(
          child: BlocListener<SenseiChatCubit, SenseiChatState>(
            listenWhen: (previous, current) =>
                previous.voiceTranscript != current.voiceTranscript,
            listener: (context, state) {
              if (state.voiceTranscript != _transcriptController.text) {
                _transcriptController.text = state.voiceTranscript;
                _transcriptController.selection = TextSelection.fromPosition(
                  TextPosition(offset: state.voiceTranscript.length),
                );
              }
            },
            child: BlocBuilder<SenseiChatCubit, SenseiChatState>(
              builder: (_, state) => Column(
                children: [
                  _buildHeader(context),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                      child: Column(
                        children: [
                          _buildStatusPills(state),
                          const SizedBox(height: 16),
                          _buildMainOrb(state),
                          const SizedBox(height: 12),
                          _buildTranscriptArea(state),
                          const Spacer(),
                          _buildCallControls(context, state),
                          const SizedBox(height: 12),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── Header ────────────────────────────────────────────────────────

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
            color: AppColors.text,
            onPressed: () => context.router.maybePop(),
          ),
          const SenseiAvatar(size: 36, ring: true),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sensei Yuki',
                    style: Style().latin(fontSize: 15, fontWeight: FontWeight.w700)),
                Text('Voice · ${widget.level}',
                    style: Style().latin(fontSize: 11.5, color: AppColors.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Status pills ──────────────────────────────────────────────────

  Widget _buildStatusPills(SenseiChatState state) {
    final livePill = _Pill(
      color: AppColors.coral,
      filled: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration:
                const BoxDecoration(shape: BoxShape.circle, color: AppColors.bg),
          ),
          const SizedBox(width: 6),
          Text('Live · $_timerText',
              style: Style().latin(
                  fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.bg)),
        ],
      ),
    );

    final modePill = _Pill(
      color: AppColors.lavender,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.auto_awesome, size: 11, color: AppColors.lavender),
          const SizedBox(width: 4),
          Text('Koreksi otomatis aktif',
              style: Style().latin(fontSize: 11, color: AppColors.lavender)),
        ],
      ),
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [livePill, const SizedBox(width: 8), modePill],
    );
  }

  // ── Main orb — 4-state reactive area ─────────────────────────────

  Widget _buildMainOrb(SenseiChatState state) {
    final isSenseiSpeaking = state.speakingId != null;
    final isAutoListening = state.isAutoListening;
    final isThinking = state.status == SenseiChatStatus.waitingReply;
    final isConfirming = state.isAwaitingConfirmation;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.drawPad,
        border: Border.all(
          color: isConfirming
              ? AppColors.coral.withValues(alpha: 0.5)
              : isAutoListening
                  ? AppColors.coral.withValues(alpha: 0.35)
                  : isSenseiSpeaking
                      ? AppColors.lavender.withValues(alpha: 0.35)
                      : AppColors.blue.withValues(alpha: 0.15),
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: isConfirming
            ? _orbConfirmation(state, key: const ValueKey('confirmation'))
            : isSenseiSpeaking
                ? _orbSpeaking(state, key: const ValueKey('speaking'))
                : isAutoListening
                    ? _orbListening(state, key: const ValueKey('listening'))
                    : isThinking
                        ? _orbThinking(key: const ValueKey('thinking'))
                        : _orbIdle(state, key: const ValueKey('idle')),
      ),
    );
  }

  // Sensei is speaking TTS
  Widget _orbSpeaking(SenseiChatState state, {Key? key}) {
    final lastSenseiMsg =
        state.messages.where((m) => m.role.name == 'sensei').lastOrNull;
    return Column(
      key: key,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            _PulseRing(size: 96, color: AppColors.lavender, delay: 0),
            _PulseRing(size: 72, color: AppColors.lavender, delay: 400),
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surfaceHi,
                border: Border.all(color: AppColors.bg, width: 2),
              ),
              alignment: Alignment.center,
              child: Text('先',
                  style: Style().jp(
                      fontSize: 24,
                      color: AppColors.lavender,
                      fontWeight: FontWeight.w500)),
            ),
          ],
        ),
        const SizedBox(height: 14),
        WaveformBars(
            controller: _waveCtrl,
            color: AppColors.lavender,
            barCount: 28,
            maxHeight: 32),
        const SizedBox(height: 8),
        Text(
          'Sensei sedang bicara...',
          style: Style().latin(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.lavender,
              letterSpacing: 1),
        ),
        if (lastSenseiMsg != null) ...[
          const SizedBox(height: 14),
          Text(
            lastSenseiMsg.jpText,
            style: Style().jp(fontSize: 18, color: AppColors.text, height: 1.5),
            textAlign: TextAlign.center,
          ),
          if (lastSenseiMsg.enText.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              lastSenseiMsg.enText,
              style: Style().latin(fontSize: 12, color: AppColors.textMuted),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ],
    );
  }

  // Confirmation window — user can review/edit before submit
  Widget _orbConfirmation(SenseiChatState state, {Key? key}) {
    final timerActive = state.isConfirmationTimerActive;

    return Column(
      key: key,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            if (timerActive)
              // Countdown ring — drains from full to empty in 2.5 s
              SizedBox(
                width: 72,
                height: 72,
                child: TweenAnimationBuilder<double>(
                  key: ValueKey(state.voiceTranscript),
                  tween: Tween(begin: 1.0, end: 0.0),
                  duration: const Duration(milliseconds: 2500),
                  builder: (_, value, __) => CircularProgressIndicator(
                    value: value,
                    strokeWidth: 3,
                    color: AppColors.coral,
                    backgroundColor: AppColors.coral.withValues(alpha: 0.15),
                  ),
                ),
              )
            else
              // Static review/edit ring
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.coral.withValues(alpha: 0.05),
                  border: Border.all(
                    color: AppColors.coral.withValues(alpha: 0.35),
                    width: 2,
                  ),
                ),
              ),
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.coral.withValues(alpha: 0.12),
              ),
              alignment: Alignment.center,
              child: Icon(
                timerActive ? Icons.mic_rounded : Icons.edit_note_rounded,
                size: 28,
                color: AppColors.coral,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          timerActive ? 'Terdengar (Tap teks untuk mengoreksi):' : 'Koreksi Teks:',
          style: Style().latin(fontSize: 10.5, color: AppColors.textMuted),
        ),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          decoration: BoxDecoration(
            color: AppColors.surfaceLo.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.coral.withValues(alpha: 0.25),
              width: 1,
            ),
          ),
          child: TextField(
            controller: _transcriptController,
            focusNode: _transcriptFocusNode,
            style: Style().jp(fontSize: 17, color: AppColors.text, height: 1.5),
            textAlign: TextAlign.center,
            maxLines: null,
            cursorColor: AppColors.coral,
            keyboardType: TextInputType.multiline,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: 'Ketik untuk membetulkan...',
              hintStyle: Style().jp(fontSize: 15, color: AppColors.textDim),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
            ),
            onChanged: (val) {
              _cubit.updateVoiceTranscript(val);
            },
          ),
        ),
        const SizedBox(height: 10),
        Text(
          timerActive
              ? 'Dikirim otomatis… atau tap untuk edit / Ulang Rekam'
              : 'Sesuaikan teks di atas lalu tap Kirim',
          style: Style().latin(
            fontSize: 10.5,
            color: timerActive ? AppColors.textMuted : AppColors.coral,
            fontWeight: timerActive ? FontWeight.normal : FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  // Auto-listening: user's turn
  Widget _orbListening(SenseiChatState state, {Key? key}) {
    final lastSenseiMsg =
        state.messages.where((m) => m.role.name == 'sensei').lastOrNull;
    final hint =
        lastSenseiMsg?.suggestedReplies.isNotEmpty == true
            ? lastSenseiMsg!.suggestedReplies.first.jp
            : null;

    return Column(
      key: key,
      children: [
        // Breathing coral orb for listening state
        AnimatedBuilder(
          animation: _listenPulseCtrl,
          builder: (_, __) {
            final scale = 1.0 + _listenPulseCtrl.value * 0.12;
            return Transform.scale(
              scale: scale,
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.coral.withValues(
                      alpha: 0.15 + _listenPulseCtrl.value * 0.10),
                  border: Border.all(
                    color: AppColors.coral
                        .withValues(alpha: 0.5 + _listenPulseCtrl.value * 0.3),
                    width: 2,
                  ),
                ),
                alignment: Alignment.center,
                child: Icon(Icons.mic_rounded, size: 30, color: AppColors.coral),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        WaveformBars(
            controller: _waveCtrl,
            color: AppColors.coral,
            barCount: 24,
            maxHeight: 28),
        const SizedBox(height: 8),
        Text(
          'Giliran Anda...',
          style: Style().latin(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.coral,
              letterSpacing: 0.8),
        ),
        const SizedBox(height: 4),
        Text(
          'Bicara sekarang — akan otomatis terkirim',
          style: Style().latin(fontSize: 10.5, color: AppColors.textMuted),
        ),
        if (hint != null) ...[
          const SizedBox(height: 10),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.coral.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Misalnya: ',
                    style: Style()
                        .latin(fontSize: 11, color: AppColors.textMuted)),
                Text(hint,
                    style: Style().jp(
                        fontSize: 13, color: AppColors.coral)),
              ],
            ),
          ),
        ],
      ],
    );
  }

  // Waiting for AI reply
  Widget _orbThinking({Key? key}) {
    return Column(
      key: key,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surfaceHi,
            border: Border.all(
                color: AppColors.lavender.withValues(alpha: 0.3), width: 2),
          ),
          alignment: Alignment.center,
          child: SizedBox(
            width: 28,
            height: 28,
            child: CircularProgressIndicator(
              color: AppColors.lavender,
              strokeWidth: 2.5,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Sensei sedang berpikir...',
          style: Style().latin(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.lavender,
              letterSpacing: 0.8),
        ),
        const SizedBox(height: 4),
        Text(
          'Sebentar ya',
          style: Style().latin(fontSize: 11, color: AppColors.textMuted),
        ),
      ],
    );
  }

  // Idle state — show last sensei message quietly
  Widget _orbIdle(SenseiChatState state, {Key? key}) {
    final lastSenseiMsg =
        state.messages.where((m) => m.role.name == 'sensei').lastOrNull;
    return Column(
      key: key,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            _PulseRing(size: 80, color: AppColors.lavender, delay: 0),
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surfaceHi,
                border: Border.all(color: AppColors.bg, width: 2),
              ),
              alignment: Alignment.center,
              child: Text('先',
                  style: Style().jp(
                      fontSize: 24,
                      color: AppColors.lavender.withValues(alpha: 0.5),
                      fontWeight: FontWeight.w500)),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (lastSenseiMsg != null) ...[
          Text(
            lastSenseiMsg.jpText,
            style: Style().jp(fontSize: 17, color: AppColors.text, height: 1.5),
            textAlign: TextAlign.center,
          ),
          if (lastSenseiMsg.enText.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              lastSenseiMsg.enText,
              style: Style().latin(fontSize: 12, color: AppColors.textMuted),
              textAlign: TextAlign.center,
            ),
          ],
        ] else ...[
          Text(
            'Siap untuk percakapan',
            style: Style()
                .latin(fontSize: 12, color: AppColors.textMuted),
          ),
        ],
      ],
    );
  }

  // ── Transcript area ────────────────────────────────────────────────

  Widget _buildTranscriptArea(SenseiChatState state) {
    final transcript = state.voiceTranscript;
    if (transcript.isEmpty || transcript == 'Mendengarkan…') {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.coral.withValues(alpha: 0.08),
        border: Border.all(color: AppColors.coral.withValues(alpha: 0.25)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.mic_rounded, size: 14, color: AppColors.coral),
              const SizedBox(width: 6),
              Text('Anda',
                  style: Style().latin(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.coral,
                      letterSpacing: 1)),
              const Spacer(),
              if (state.voiceConfidence > 0)
                Text(
                  '${(state.voiceConfidence * 100).toInt()}%',
                  style: Style().latin(fontSize: 11, color: AppColors.coral),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            transcript,
            style: Style().jp(fontSize: 17, color: AppColors.text, height: 1.5),
          ),
        ],
      ),
    );
  }

  // ── Call controls ─────────────────────────────────────────────────

  Widget _buildCallControls(BuildContext context, SenseiChatState state) {
    final isSenseiSpeaking = state.speakingId != null;
    final isAutoListening = state.isAutoListening;
    final isProcessing = state.status == SenseiChatStatus.waitingReply;
    final isConfirming = state.isAwaitingConfirmation;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        // During confirmation: "Ulang Rekam" replaces the replay button
        isConfirming
            ? _ControlButton(
                icon: Icons.refresh_rounded,
                label: 'Ulang Rekam',
                color: AppColors.coral,
                onTap: () {
                  HapticFeedback.mediumImpact();
                  _cubit.redoVoiceInput();
                },
              )
            : _ControlButton(
                icon: Icons.replay_rounded,
                label: 'Ulangi',
                color: AppColors.textMuted,
                onTap: isSenseiSpeaking || isProcessing
                    ? null
                    : () {
                        final lastSensei = state.messages
                            .where((m) => m.role.name == 'sensei')
                            .lastOrNull;
                        if (lastSensei != null) _cubit.speakMessage(lastSensei);
                      },
              ),

        // Centre: mic button — behaviour changes per state
        Column(
          children: [
            _buildMicButton(state, isSenseiSpeaking, isAutoListening, isProcessing, isConfirming),
            const SizedBox(height: 6),
            Text(
              _micLabel(isSenseiSpeaking, isAutoListening, isProcessing, isConfirming),
              style: Style().latin(
                  fontSize: 10.5,
                  color: AppColors.coral,
                  fontWeight: FontWeight.w600),
            ),
          ],
        ),

        // End call
        _ControlButton(
          icon: Icons.close_rounded,
          label: 'Selesai',
          color: AppColors.textMuted,
          onTap: () => context.router.maybePop(),
        ),
      ],
    );
  }

  Widget _buildMicButton(
    SenseiChatState state,
    bool isSenseiSpeaking,
    bool isAutoListening,
    bool isProcessing,
    bool isConfirming,
  ) {
    if (isProcessing || isSenseiSpeaking) {
      return Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.surface,
          border: Border.all(color: AppColors.coral.withValues(alpha: 0.35)),
        ),
        alignment: Alignment.center,
        child: SizedBox(
          width: 28,
          height: 28,
          child: CircularProgressIndicator(color: AppColors.coral, strokeWidth: 2),
        ),
      );
    }

    if (isConfirming) {
      // Tap to send immediately, skipping the countdown
      return GestureDetector(
        onTap: () {
          HapticFeedback.mediumImpact();
          _cubit.submitAutoListenNow();
        },
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.coral,
            boxShadow: [
              BoxShadow(
                color: AppColors.coral.withValues(alpha: 0.3),
                blurRadius: 16,
                spreadRadius: 2,
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Icon(Icons.send_rounded, size: 28, color: AppColors.bg),
        ),
      );
    }

    if (isAutoListening) {
      // Tap to submit early
      return GestureDetector(
        onTap: () {
          HapticFeedback.mediumImpact();
          _cubit.submitAutoListenNow();
        },
        child: AnimatedBuilder(
          animation: _listenPulseCtrl,
          builder: (_, __) {
            final glow =
                AppColors.coral.withValues(alpha: 0.25 + _listenPulseCtrl.value * 0.3);
            return Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.coral,
                boxShadow: [
                  BoxShadow(
                    color: glow,
                    blurRadius: 20 + _listenPulseCtrl.value * 12,
                    spreadRadius: 2 + _listenPulseCtrl.value * 4,
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Icon(Icons.send_rounded, size: 28, color: AppColors.bg),
            );
          },
        ),
      );
    }

    // Default: hold-to-speak
    return GestureDetector(
      onTapDown: (_) => _onHoldStart(),
      onTapUp: (_) => _onHoldEnd(),
      onTapCancel: _onHoldEnd,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: _isHolding ? 80 : 72,
        height: _isHolding ? 80 : 72,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.coral,
          boxShadow: [
            BoxShadow(
              color: AppColors.coral.withValues(alpha: _isHolding ? 0.5 : 0.2),
              blurRadius: _isHolding ? 28 : 12,
              spreadRadius: _isHolding ? 4 : 0,
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Icon(Icons.mic_rounded, size: 32, color: AppColors.bg),
      ),
    );
  }

  String _micLabel(
    bool isSenseiSpeaking,
    bool isAutoListening,
    bool isProcessing,
    bool isConfirming,
  ) {
    if (isProcessing) return 'Mengirim...';
    if (isSenseiSpeaking) return 'Mendengar...';
    if (isConfirming) return 'Kirim';
    if (isAutoListening) return 'Tap untuk kirim';
    return 'Tahan untuk bicara';
  }
}

// ── Helper widgets ────────────────────────────────────────────────

class _PulseRing extends StatefulWidget {
  final double size;
  final Color color;
  final int delay;
  const _PulseRing({required this.size, required this.color, required this.delay});

  @override
  State<_PulseRing> createState() => _PulseRingState();
}

class _PulseRingState extends State<_PulseRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _ctrl.repeat();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.color.withValues(alpha: (1 - _ctrl.value) * 0.10),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final Color color;
  final bool filled;
  final Widget child;
  const _Pill({required this.color, required this.child, this.filled = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: filled ? color : color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(99),
      ),
      child: child,
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;
  const _ControlButton(
      {required this.icon,
      required this.label,
      required this.color,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    final active = onTap != null;
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(99),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface,
              border: Border.all(color: AppColors.line),
            ),
            child: Icon(icon,
                size: 22,
                color: active ? color : color.withValues(alpha: 0.35)),
          ),
        ),
        const SizedBox(height: 6),
        Text(label,
            style: Style().latin(
                fontSize: 10.5,
                color: active ? color : color.withValues(alpha: 0.35))),
      ],
    );
  }
}

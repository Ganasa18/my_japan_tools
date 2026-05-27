// lib/presentation/sensei/sensei_chat_screen.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/bloc/sensei/sensei_chat_cubit.dart';
import 'package:my_japan_tools/bloc/sensei/sensei_chat_state.dart';
import 'package:my_japan_tools/domain/models/sensei/sensei_models.dart';
import 'package:my_japan_tools/injection/injector.dart';
// import 'package:my_japan_tools/presentation/sensei/sensei_voice_screen.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/chat_bubble.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/chat_composer.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/quick_replies_row.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/sensei_avatar.dart';
import 'package:my_japan_tools/presentation/sensei/widgets/thinking_bubble.dart';
import 'package:my_japan_tools/routing/route.gr.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';

@RoutePage()
class SenseiChatScreen extends StatefulWidget {
  final String scenario;
  final String level;

  const SenseiChatScreen({
    super.key,
    @PathParam() required this.scenario,
    @PathParam() required this.level,
  });

  @override
  State<SenseiChatScreen> createState() => _SenseiChatScreenState();
}

class _SenseiChatScreenState extends State<SenseiChatScreen> {
  late final SenseiChatCubit _cubit;
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _cubit = inject<SenseiChatCubit>();
    _cubit.startSession(scenario: widget.scenario, level: widget.level);
  }

  @override
  void dispose() {
    _cubit.close();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: BlocConsumer<SenseiChatCubit, SenseiChatState>(
                  listener: (_, state) {
                    if (state.messages.isNotEmpty) _scrollToBottom();
                  },
                  builder: (_, state) => _buildMessageList(state),
                ),
              ),
              BlocBuilder<SenseiChatCubit, SenseiChatState>(
                builder: (_, state) {
                  if (state.lastSuggestedReplies.isNotEmpty &&
                      !state.isThinking) {
                    return QuickRepliesRow(
                      replies: state.lastSuggestedReplies,
                      onTap: _cubit.sendMessage,
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
              ChatComposer(
                onSend: _cubit.sendMessage,
                onMicTap: () => context.pushRoute(
                  SenseiVoiceRoute(scenario: widget.scenario, level: widget.level),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return BlocBuilder<SenseiChatCubit, SenseiChatState>(
      buildWhen: (prev, curr) =>
          prev.isStrictMode != curr.isStrictMode ||
          prev.learningMode != curr.learningMode,
      builder: (_, state) {
        final modeLabel = switch (state.learningMode) {
          SenseiLearningMode.bunpou => 'Bunpou · ${state.learningTopic}',
          SenseiLearningMode.joshi  => 'Joshi · ${state.learningTopic}',
          SenseiLearningMode.kaiwa  => 'Kaiwa · ${widget.level}',
          SenseiLearningMode.freeTalk => '${widget.scenario} · ${widget.level}',
        };
        return Container(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.line)),
          ),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
                color: AppColors.text,
                onPressed: () => context.router.maybePop(),
              ),
              const SenseiAvatar(size: 40, ring: true),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Sensei Yuki',
                          style: Style().latin(fontSize: 15, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.mint,
                            boxShadow: [
                              BoxShadow(color: AppColors.mint.withValues(alpha: 0.4), blurRadius: 4, spreadRadius: 1),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Text(
                      modeLabel,
                      style: Style().latin(fontSize: 11.5, color: AppColors.textMuted),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              // Strict mode toggle
              Tooltip(
                message: state.isStrictMode ? 'Strict Mode: ON (koreksi agresif)' : 'Aktifkan Strict Mode',
                child: GestureDetector(
                  onTap: _cubit.toggleStrictMode,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    decoration: BoxDecoration(
                      color: state.isStrictMode
                          ? AppColors.coral.withValues(alpha: 0.15)
                          : AppColors.surface,
                      border: Border.all(
                        color: state.isStrictMode ? AppColors.coral : AppColors.line,
                      ),
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.spellcheck_rounded,
                          size: 13,
                          color: state.isStrictMode ? AppColors.coral : AppColors.textMuted,
                        ),
                        if (state.isStrictMode) ...[
                          const SizedBox(width: 4),
                          Text(
                            'Strict',
                            style: Style().latin(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppColors.coral),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.more_horiz_rounded, size: 22),
                color: AppColors.textMuted,
                onPressed: () {},
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMessageList(SenseiChatState state) {
    final messages = state.messages;
    final itemCount = messages.length + (state.isThinking ? 1 : 0);

    if (state.status == SenseiChatStatus.loading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.lavender),
      );
    }

    if (state.status == SenseiChatStatus.error) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline_rounded, color: AppColors.coral, size: 36),
              const SizedBox(height: 12),
              Text(
                state.errorMessage ?? 'Waduh, ada masalah',
                style: Style().latin(fontSize: 13, color: AppColors.textMuted),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => _cubit.startSession(
                  scenario: widget.scenario,
                  level: widget.level,
                ),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.lavender, foregroundColor: AppColors.bg),
                child: const Text('Coba lagi'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      itemCount: itemCount,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) {
        if (i == messages.length) return const ThinkingBubble();
        final msg = messages[i];
        if (msg.role == MessageRole.user) {
          return UserBubble(message: msg);
        }
        return SenseiBubble(
          message: msg,
          onSpeak: () => _cubit.speakMessage(msg),
          onSpeakText: _cubit.speakText,
          isSpeaking: state.speakingId == msg.id,
          speakingText: state.speakingText,
        );
      },
    );
  }
}

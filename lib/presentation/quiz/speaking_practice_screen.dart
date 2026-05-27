import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_japan_tools/bloc/quiz/speaking_cubit.dart';
import 'package:my_japan_tools/bloc/quiz/speaking_state.dart';
import 'package:my_japan_tools/infrastructure/datasource/local/stt_local_datasource.dart';
import 'package:my_japan_tools/injection/injector.dart';
import 'package:my_japan_tools/presentation/widgets/app_card.dart';
import 'package:my_japan_tools/presentation/widgets/app_icon_button.dart';
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:my_japan_tools/theme/text_style_theme.dart';
import 'package:my_japan_tools/config/app_config.dart';

@RoutePage()
class SpeakingPracticeScreen extends StatefulWidget {
  const SpeakingPracticeScreen({super.key});

  @override
  State<SpeakingPracticeScreen> createState() => _SpeakingPracticeScreenState();
}

class _SpeakingPracticeScreenState extends State<SpeakingPracticeScreen>
    with SingleTickerProviderStateMixin {
  late final SpeakingCubit _cubit;
  late final AnimationController _rippleController;

  @override
  void initState() {
    super.initState();
    _cubit = inject<SpeakingCubit>();
    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
    _cubit.loadNextRandom();

    // Pre-initialize STT to reduce delay when first speaking
    inject<SttLocalDatasource>().init();
  }

  void _startListening() {
    HapticFeedback.mediumImpact();
    _cubit.startListening();
  }

  void _stopListening() {
    HapticFeedback.lightImpact();
    _cubit.stopListening();
  }

  void _nextWord() {
    _cubit.loadNextRandom();
  }

  @override
  void dispose() {
    _rippleController.dispose();
    _cubit.close();
    super.dispose();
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
              _buildHeader(context),
              Expanded(
                child: BlocBuilder<SpeakingCubit, SpeakingState>(
                  builder: (context, state) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildTargetWord(state),
                        Space.h(40),
                        _buildMicrophoneSection(state),
                        Space.h(40),
                        _buildFeedbackText(state),
                      ],
                    );
                  },
                ),
              ),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSetting.setWidth(20),
        AppSetting.setHeight(16),
        AppSetting.setWidth(20),
        0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              AppIconButton(
                icon: Icons.arrow_back_ios_new_rounded,
                onPressed: () => context.router.maybePop(),
              ),
              Space.w(22),
              Text(
                "Speaking",
                style: Style().latin(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          AppIconButton(
            icon: Icons.info_outline_rounded,
            onPressed: () => _showOfflineInstruction(context),
          ),
        ],
      ),
    );
  }

  void _showOfflineInstruction(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(
          "Offline Speech Recognition",
          style: Style().latin(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        content: Text(
          "For the best experience without internet on Android:\n\n"
          "1. Go to device Settings\n"
          "2. System > Languages & input\n"
          "3. On-device speech recognition\n"
          "4. Download 'Japanese (Japan)'",
          style: Style().latin(
            fontSize: 14,
            color: AppColors.text,
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Got it",
              style: Style().latin(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.mint,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTargetWord(SpeakingState state) {
    return AppCard(
      margin: EdgeInsets.symmetric(horizontal: AppSetting.setWidth(32)),
      padding: EdgeInsets.all(AppSetting.setWidth(40)),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSetting.setWidth(20),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    state.targetWord,
                    style: Style().jp(
                      fontSize: 80,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Space.h(10),
          Text(
            state.targetRomaji.toUpperCase(),
            style: Style().latin(
              fontSize: 20,
              color: AppColors.textMuted,
              fontWeight: FontWeight.w600,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMicrophoneSection(SpeakingState state) {
    bool isListening = state.maybeWhen(
      listening: (_, __, ___, ____) => true,
      orElse: () => false,
    );

    return GestureDetector(
      onTapDown: (_) {
        if (!isListening) _startListening();
      },
      onTapUp: (_) {
        if (isListening) _stopListening();
      },
      onTapCancel: () {
        if (isListening) _stopListening();
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (isListening)
            AnimatedBuilder(
              animation: _rippleController,
              builder: (context, child) {
                return Container(
                  width:
                      AppSetting.setWidth(100) +
                      (_rippleController.value * AppSetting.setWidth(50)),
                  height:
                      AppSetting.setWidth(100) +
                      (_rippleController.value * AppSetting.setWidth(50)),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.coral.withValues(
                      alpha: 0.2 - (_rippleController.value * 0.2),
                    ),
                  ),
                );
              },
            ),
          Container(
            width: AppSetting.setWidth(200),
            height: AppSetting.setWidth(200),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isListening ? AppColors.coral : AppColors.surfaceHi,
              boxShadow: [
                if (isListening)
                  BoxShadow(
                    color: AppColors.coral.withValues(alpha: 0.4),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
              ],
            ),
            child: Icon(
              Icons.mic_rounded,
              size: AppSetting.setWidth(100),
              color: isListening ? Colors.white : AppColors.text,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedbackText(SpeakingState state) {
    return SizedBox(
      height: AppSetting.setHeight(200),
      child: state.when(
        initial: (_, __, ___) => Text(
          "Hold to speak",
          style: Style().latin(
            fontSize: AppSetting.setFontSize(34),
            color: AppColors.textMuted,
          ),
        ),
        listening: (_, __, ___, text) => Text(
          text,
          style: Style().jp(
            fontSize: AppSetting.setFontSize(20),
            color: AppColors.text,
          ),
        ),
        success: (_, __, ___, text) => Column(
          children: [
            Text(
              "Great! You said '$text'",
              style: Style().latin(
                fontSize: AppSetting.setFontSize(16),
                color: AppColors.mint,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        failed: (_, __, ___, text) => Column(
          children: [
            Text(
              "You said: $text",
              style: Style().jp(fontSize: 16, color: AppColors.coral),
            ),
            Text(
              "Try again",
              style: Style().latin(
                fontSize: 14,
                color: AppColors.coral,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        error: (_, __, ___, error) => Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSetting.setWidth(20)),
          child: Text(
            error,
            style: Style().latin(fontSize: 14, color: AppColors.coral),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: EdgeInsets.all(AppSetting.setWidth(60)),
      child: BlocBuilder<SpeakingCubit, SpeakingState>(
        builder: (context, state) {
          bool isSuccess = state.maybeWhen(
            success: (_, __, ___, ____) => true,
            orElse: () => false,
          );

          return GestureDetector(
            onTap: isSuccess ? _nextWord : null,
            child: Container(
              height: AppSetting.setHeight(150),
              decoration: BoxDecoration(
                color: isSuccess ? AppColors.mint : AppColors.surface,
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: Text(
                isSuccess ? "Next Word" : "Skip",
                style: Style().latin(
                  fontSize: AppSetting.setFontSize(50),
                  fontWeight: FontWeight.w800,
                  color: isSuccess ? AppColors.bg : AppColors.textMuted,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

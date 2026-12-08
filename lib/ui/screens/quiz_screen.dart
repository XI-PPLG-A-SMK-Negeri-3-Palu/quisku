import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme/app_theme.dart';
import '../../state/quiz_controller.dart';
import '../widgets/quiz_home_view.dart';
import '../widgets/quiz_question_view.dart';
import '../widgets/quiz_result_view.dart';
import '../widgets/sakura_backdrop.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key, required this.controller});

  final QuizController controller;

  @override
  Widget build(BuildContext context) {
    final bool reduceMotion = MediaQuery.disableAnimationsOf(context);
    final Duration stageDuration = reduceMotion
        ? Duration.zero
        : AppMotion.stageSwitch;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
        systemStatusBarContrastEnforced: false,
        systemNavigationBarContrastEnforced: false,
      ),
      child: Scaffold(
      body: ListenableBuilder(
        listenable: controller,
        builder: (BuildContext context, Widget? child) {
          final SakuraBackdropDensity density =
              controller.stage == QuizStage.home
              ? SakuraBackdropDensity.home
              : SakuraBackdropDensity.subtle;
          final ValueKey<String> activeStageKey = ValueKey<String>(
            'stage_${controller.stage.name}',
          );

          return Stack(
            fit: StackFit.expand,
            children: <Widget>[
              SakuraBackdrop(density: density),
              SafeArea(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: AnimatedSwitcher(
                      duration: stageDuration,
                      reverseDuration: stageDuration,
                      layoutBuilder:
                          (
                            Widget? currentChild,
                            List<Widget> previousChildren,
                          ) {
                            return Stack(
                              alignment: Alignment.topCenter,
                              children: <Widget>[
                                ...previousChildren,
                                ?currentChild,
                              ],
                            );
                          },
                      transitionBuilder:
                          (Widget child, Animation<double> animation) {
                            final bool isIncoming = child.key == activeStageKey;
                            final CurvedAnimation curved = CurvedAnimation(
                              parent: animation,
                              curve: isIncoming
                                  ? AppMotion.standard
                                  : AppMotion.exit,
                            );
                            // Vertical Shared-Axis:
                            // layar lama naik & fade out, layar baru muncul dari bawah & fade in
                            final Tween<Offset> slideTween = isIncoming
                                ? Tween<Offset>(
                                    begin: const Offset(
                                      0,
                                      AppMotion.verticalTravel,
                                    ),
                                    end: Offset.zero,
                                  )
                                : Tween<Offset>(
                                    begin: const Offset(
                                      0,
                                      -AppMotion.verticalTravel,
                                    ),
                                    end: Offset.zero,
                                  );

                            return FadeTransition(
                              opacity: curved,
                              child: SlideTransition(
                                position: slideTween.animate(curved),
                                child: child,
                              ),
                            );
                          },
                      child: _buildCurrentStage(activeStageKey),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
      ),
    );
  }

  Widget _buildCurrentStage(Key stageKey) {
    switch (controller.stage) {
      case QuizStage.home:
        return QuizHomeView(key: stageKey, onStartQuiz: controller.startQuiz);
      case QuizStage.active:
        return QuizQuestionView(
          key: stageKey,
          question: controller.currentQuestion,
          questionNumber: controller.currentQuestionNumber,
          totalQuestions: controller.totalQuestions,
          progress: controller.progress,
          selectedOptionIndex: controller.selectedOptionIndex,
          isLastQuestion: controller.isLastQuestion,
          onSelectOption: controller.submitAnswer,
          onNext: controller.nextQuestion,
          onExitHome: controller.returnHome,
        );
      case QuizStage.completed:
        return QuizResultView(
          key: stageKey,
          summary: controller.summary,
          onRestartQuiz: controller.restartQuiz,
          onReturnHome: controller.returnHome,
        );
    }
  }
}

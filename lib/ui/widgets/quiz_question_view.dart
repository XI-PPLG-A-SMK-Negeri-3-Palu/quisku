import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';
import '../../domain/models/quiz_question.dart';
import 'answer_option_card.dart';

class QuizQuestionView extends StatefulWidget {
  const QuizQuestionView({
    super.key,
    required this.question,
    required this.questionNumber,
    required this.totalQuestions,
    required this.progress,
    required this.selectedOptionIndex,
    required this.isLastQuestion,
    required this.onSelectOption,
    required this.onNext,
    required this.onExitHome,
  });

  final QuizQuestion question;
  final int questionNumber;
  final int totalQuestions;
  final double progress;
  final int? selectedOptionIndex;
  final bool isLastQuestion;
  final ValueChanged<int> onSelectOption;
  final VoidCallback onNext;
  final VoidCallback onExitHome;

  @override
  State<QuizQuestionView> createState() => _QuizQuestionViewState();
}

class _QuizQuestionViewState extends State<QuizQuestionView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void didUpdateWidget(covariant QuizQuestionView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.question.id != widget.question.id &&
        _scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  bool get _hasAnswered => widget.selectedOptionIndex != null;
  bool get _isCorrect =>
      _hasAnswered &&
      widget.question.isCorrectChoice(widget.selectedOptionIndex!);

  AnswerOptionVisualState _visualStateFor(int index) {
    if (!_hasAnswered) {
      return AnswerOptionVisualState.neutral;
    }
    if (index == widget.question.correctIndex) {
      return AnswerOptionVisualState.correct;
    }
    if (index == widget.selectedOptionIndex) {
      return AnswerOptionVisualState.wrong;
    }
    return AnswerOptionVisualState.dimmed;
  }

  @override
  Widget build(BuildContext context) {
    final bool reduceMotion = MediaQuery.disableAnimationsOf(context);
    final Duration switchDuration = reduceMotion
        ? Duration.zero
        : AppMotion.questionSwitch;
    final Duration feedbackDuration = reduceMotion
        ? Duration.zero
        : AppMotion.feedback;

    return SingleChildScrollView(
      controller: _scrollController,
      primary: false,
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              TextButton.icon(
                key: const Key('exit_to_home_button'),
                onPressed: widget.onExitHome,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.inkSecondary,
                  padding: const EdgeInsets.fromLTRB(0, 6, 10, 6),
                  minimumSize: Size.zero,
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                icon: const Icon(Icons.arrow_back_rounded, size: 16),
                label: const Text(
                  'Beranda',
                  style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500),
                ),
              ),
              const Spacer(),
              Text(
                'Soal ${widget.questionNumber} dari ${widget.totalQuestions}',
                key: const Key('question_number_label'),
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.inkPrimary,
                  fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(
              begin: 0,
              end: widget.progress.clamp(0.0, 1.0),
            ),
            duration: switchDuration,
            curve: AppMotion.standard,
            builder: (BuildContext context, double value, Widget? child) {
              return Container(
                height: 2.5,
                color: AppColors.blushWash,
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: value,
                  child: Container(color: AppColors.primary),
                ),
              );
            },
          ),
          const SizedBox(height: 26),
          // Horizontal Shared-Axis Transition: soal lama geser halus ke kiri & fade out,
          // soal baru masuk halus dari kanan ke kiri & fade in.
          AnimatedSwitcher(
            duration: switchDuration,
            reverseDuration: switchDuration,
            layoutBuilder:
                (Widget? currentChild, List<Widget> previousChildren) {
                  return Stack(
                    alignment: Alignment.topCenter,
                    children: <Widget>[
                      ...previousChildren,
                      ?currentChild,
                    ],
                  );
                },
            transitionBuilder: (Widget child, Animation<double> animation) {
              final bool isIncoming =
                  child.key == ValueKey<String>('q_${widget.question.id}');
              final Animation<double> curved = CurvedAnimation(
                parent: animation,
                curve: isIncoming ? AppMotion.standard : AppMotion.exit,
              );
              final Tween<Offset> slideTween = isIncoming
                  ? Tween<Offset>(
                      begin: const Offset(AppMotion.horizontalTravel, 0),
                      end: Offset.zero,
                    )
                  : Tween<Offset>(
                      begin: const Offset(-AppMotion.horizontalTravel, 0),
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
            child: Column(
              key: ValueKey<String>('q_${widget.question.id}'),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  widget.question.topic.label.toUpperCase(),
                  style: AppTypography.kicker,
                ),
                const SizedBox(height: 10),
                Text(
                  widget.question.prompt,
                  key: const Key('question_prompt_text'),
                  style: AppTypography.questionHeading,
                ),
                const SizedBox(height: 24),
                for (
                  int i = 0;
                  i < widget.question.options.length;
                  i++
                ) ...<Widget>[
                  AnswerOptionCard(
                    key: Key('option_$i'),
                    index: i,
                    label: widget.question.options[i],
                    state: _visualStateFor(i),
                    onTap: _hasAnswered ? null : () => widget.onSelectOption(i),
                  ),
                  if (i < widget.question.options.length - 1)
                    const SizedBox(height: 10),
                ],
                const SizedBox(height: 20),
                AnimatedSwitcher(
                  duration: feedbackDuration,
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                        final CurvedAnimation curved = CurvedAnimation(
                          parent: animation,
                          curve: AppMotion.standard,
                        );
                        return FadeTransition(
                          opacity: curved,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.06),
                              end: Offset.zero,
                            ).animate(curved),
                            child: child,
                          ),
                        );
                      },
                  child: _hasAnswered
                      ? _FeedbackPanel(
                          key: ValueKey<String>(
                            'feedback_${widget.question.id}',
                          ),
                          isCorrect: _isCorrect,
                          correctOptionLetter: _optionLetter(
                            widget.question.correctIndex,
                          ),
                          explanation: widget.question.explanation,
                          isLastQuestion: widget.isLastQuestion,
                          onNext: widget.onNext,
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  static const List<String> _letters = <String>['A', 'B', 'C', 'D', 'E'];

  String _optionLetter(int index) =>
      index >= 0 && index < _letters.length ? _letters[index] : '${index + 1}';
}

class _FeedbackPanel extends StatelessWidget {
  const _FeedbackPanel({
    super.key,
    required this.isCorrect,
    required this.correctOptionLetter,
    required this.explanation,
    required this.isLastQuestion,
    required this.onNext,
  });

  final bool isCorrect;
  final String correctOptionLetter;
  final String explanation;
  final bool isLastQuestion;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final Color bgColor = isCorrect
        ? AppColors.successSoft
        : AppColors.errorSoft;
    final Color borderColor = isCorrect
        ? AppColors.successBorder
        : AppColors.errorBorder;
    final Color accentColor = isCorrect ? AppColors.success : AppColors.error;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Container(
          key: const Key('feedback_banner'),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor, width: 1.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Icon(
                    isCorrect
                        ? Icons.check_circle_outline_rounded
                        : Icons.highlight_off_rounded,
                    size: 18,
                    color: accentColor,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      isCorrect
                          ? 'Jawaban Benar'
                          : 'Jawaban Salah · Jawaban tepat: $correctOptionLetter',
                      key: const Key('feedback_status_text'),
                      style: TextStyle(
                        fontSize: 13.8,
                        fontWeight: FontWeight.w700,
                        color: accentColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                explanation,
                style: const TextStyle(
                  fontSize: 13.3,
                  color: AppColors.inkSecondary,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        FilledButton(
          key: const Key('next_question_button'),
          onPressed: () {
            FocusManager.instance.primaryFocus?.unfocus();
            onNext();
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(isLastQuestion ? 'Lihat Ringkasan Skor' : 'Soal Berikutnya'),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_rounded, size: 17),
            ],
          ),
        ),
      ],
    );
  }
}

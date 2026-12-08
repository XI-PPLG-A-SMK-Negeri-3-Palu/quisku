import 'package:flutter/foundation.dart';

import '../domain/data/question_repository.dart';
import '../domain/models/quiz_question.dart';
import '../domain/models/quiz_summary.dart';
import '../domain/models/quiz_topic.dart';
import '../domain/services/quiz_evaluator.dart';

enum QuizStage { home, active, completed }

typedef QuestionLoader = List<QuizQuestion> Function();

class QuizController extends ChangeNotifier {
  QuizController({QuestionLoader? questionLoader})
    : _questionLoader = questionLoader ?? QuestionRepository.allQuestions;

  final QuestionLoader _questionLoader;

  QuizStage _stage = QuizStage.home;
  List<QuizQuestion> _questions = const <QuizQuestion>[];
  int _currentIndex = 0;
  int? _selectedOptionIndex;
  final List<AnswerRecord> _records = <AnswerRecord>[];

  QuizStage get stage => _stage;
  List<QuizQuestion> get questions => _questions;
  int get totalQuestions => _questions.length;
  int get currentIndex => _currentIndex;
  int get currentQuestionNumber => _questions.isEmpty ? 0 : _currentIndex + 1;
  QuizQuestion get currentQuestion => _questions[_currentIndex];
  int? get selectedOptionIndex => _selectedOptionIndex;
  bool get hasAnsweredCurrent => _selectedOptionIndex != null;
  bool get isLastQuestion =>
      _questions.isNotEmpty && _currentIndex >= _questions.length - 1;

  bool get isCurrentAnswerCorrect {
    final int? selected = _selectedOptionIndex;
    if (selected == null || _questions.isEmpty) {
      return false;
    }
    return QuizEvaluator.checkAnswer(currentQuestion, selected);
  }

  int get correctCount =>
      _records.where((AnswerRecord record) => record.isCorrect).length;

  double get progress {
    if (_questions.isEmpty) {
      return 0.0;
    }
    return currentQuestionNumber / _questions.length;
  }

  QuizSummary get summary =>
      QuizEvaluator.buildSummary(topic: QuizTopic.mixed, records: _records);

  void startQuiz() {
    final List<QuizQuestion> loaded = _questionLoader();
    if (loaded.isEmpty) {
      return;
    }
    _questions = List<QuizQuestion>.unmodifiable(loaded);
    _currentIndex = 0;
    _selectedOptionIndex = null;
    _records.clear();
    _stage = QuizStage.active;
    notifyListeners();
  }

  void submitAnswer(int optionIndex) {
    if (_stage != QuizStage.active || hasAnsweredCurrent) {
      return;
    }
    final QuizQuestion question = currentQuestion;
    if (optionIndex < 0 || optionIndex >= question.options.length) {
      return;
    }

    final bool isCorrect = QuizEvaluator.checkAnswer(question, optionIndex);
    _selectedOptionIndex = optionIndex;
    _records.add(
      AnswerRecord(
        question: question,
        selectedIndex: optionIndex,
        isCorrect: isCorrect,
      ),
    );
    notifyListeners();
  }

  void nextQuestion() {
    if (_stage != QuizStage.active || !hasAnsweredCurrent) {
      return;
    }
    if (isLastQuestion) {
      _stage = QuizStage.completed;
    } else {
      _currentIndex += 1;
      _selectedOptionIndex = null;
    }
    notifyListeners();
  }

  void restartQuiz() {
    startQuiz();
  }

  void returnHome() {
    _stage = QuizStage.home;
    _questions = const <QuizQuestion>[];
    _currentIndex = 0;
    _selectedOptionIndex = null;
    _records.clear();
    notifyListeners();
  }
}

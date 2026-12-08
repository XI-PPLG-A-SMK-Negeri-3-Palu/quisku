import '../models/quiz_question.dart';
import '../models/quiz_summary.dart';
import '../models/quiz_topic.dart';

class QuizEvaluator {
  const QuizEvaluator._();

  static bool checkAnswer(QuizQuestion question, int selectedIndex) {
    if (selectedIndex < 0 || selectedIndex >= question.options.length) {
      return false;
    }
    return question.isCorrectChoice(selectedIndex);
  }

  static int calculateScore({
    required int correctCount,
    required int totalQuestions,
  }) {
    if (totalQuestions <= 0) {
      return 0;
    }
    final int clampedCorrect = correctCount.clamp(0, totalQuestions);
    return ((clampedCorrect / totalQuestions) * 100).round();
  }

  static QuizGrade resolveGrade({
    required int correctCount,
    required int totalQuestions,
  }) {
    if (totalQuestions <= 0) {
      return QuizGrade.needsPractice;
    }
    final double ratio = correctCount.clamp(0, totalQuestions) / totalQuestions;
    if (ratio >= 0.85) {
      return QuizGrade.excellent;
    }
    if (ratio >= 0.70) {
      return QuizGrade.good;
    }
    if (ratio >= 0.50) {
      return QuizGrade.fair;
    }
    return QuizGrade.needsPractice;
  }

  static QuizSummary buildSummary({
    required QuizTopic topic,
    required List<AnswerRecord> records,
  }) {
    final int total = records.length;
    final int correct = records.where((AnswerRecord r) => r.isCorrect).length;
    final int wrong = total - correct;
    final double accuracy = total == 0 ? 0.0 : correct / total;

    return QuizSummary(
      topic: topic,
      totalQuestions: total,
      correctCount: correct,
      wrongCount: wrong,
      score: calculateScore(correctCount: correct, totalQuestions: total),
      accuracy: accuracy,
      grade: resolveGrade(correctCount: correct, totalQuestions: total),
      records: List<AnswerRecord>.unmodifiable(records),
    );
  }
}

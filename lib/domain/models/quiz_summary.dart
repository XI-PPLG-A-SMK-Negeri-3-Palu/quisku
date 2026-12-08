import 'quiz_question.dart';
import 'quiz_topic.dart';

enum QuizGrade {
  excellent,
  good,
  fair,
  needsPractice;

  String get label {
    switch (this) {
      case QuizGrade.excellent:
        return 'Sangat Baik';
      case QuizGrade.good:
        return 'Baik';
      case QuizGrade.fair:
        return 'Cukup';
      case QuizGrade.needsPractice:
        return 'Perlu Latihan';
    }
  }

  String get message {
    switch (this) {
      case QuizGrade.excellent:
        return 'Penguasaan materi sangat matang dan teliti.';
      case QuizGrade.good:
        return 'Pemahaman konsep sudah kuat, tinggal sedikit ketelitian lagi.';
      case QuizGrade.fair:
        return 'Dasar materi sudah dipahami, coba tinjau ulang bagian yang keliru.';
      case QuizGrade.needsPractice:
        return 'Jangan ragu untuk mengulang kuis dan mempelajari pembahasannya.';
    }
  }
}

class AnswerRecord {
  const AnswerRecord({
    required this.question,
    required this.selectedIndex,
    required this.isCorrect,
  });

  final QuizQuestion question;
  final int selectedIndex;
  final bool isCorrect;

  String get selectedOptionText => question.options[selectedIndex];
}

class QuizSummary {
  const QuizSummary({
    required this.topic,
    required this.totalQuestions,
    required this.correctCount,
    required this.wrongCount,
    required this.score,
    required this.accuracy,
    required this.grade,
    required this.records,
  });

  final QuizTopic topic;
  final int totalQuestions;
  final int correctCount;
  final int wrongCount;
  final int score;
  final double accuracy;
  final QuizGrade grade;
  final List<AnswerRecord> records;
}

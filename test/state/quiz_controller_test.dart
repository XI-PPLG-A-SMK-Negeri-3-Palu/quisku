import 'package:flutter_test/flutter_test.dart';
import 'package:quizku/domain/models/quiz_summary.dart';
import 'package:quizku/state/quiz_controller.dart';

void main() {
  group('QuizController', () {
    test('mengelola alur 30 soal, penguncian jawaban, skor, dan reset', () {
      final QuizController controller = QuizController();

      expect(controller.stage, equals(QuizStage.home));

      controller.startQuiz();
      expect(controller.stage, equals(QuizStage.active));
      expect(controller.currentQuestionNumber, equals(1));
      expect(controller.totalQuestions, equals(30));
      expect(controller.hasAnsweredCurrent, isFalse);

      // Tidak bisa lanjut sebelum menjawab
      controller.nextQuestion();
      expect(controller.currentQuestionNumber, equals(1));

      // Jawab benar soal 1, lalu coba ganti pilihan (harus terkunci)
      final int firstCorrect = controller.currentQuestion.correctIndex;
      final int firstWrong = (firstCorrect + 1) % 4;
      controller.submitAnswer(firstCorrect);
      expect(controller.hasAnsweredCurrent, isTrue);
      expect(controller.isCurrentAnswerCorrect, isTrue);
      expect(controller.correctCount, equals(1));

      controller.submitAnswer(firstWrong);
      expect(controller.selectedOptionIndex, equals(firstCorrect));
      expect(controller.correctCount, equals(1));

      // Selesaikan 29 soal berikutnya (6 salah, 23 benar -> total 24/30 = 80 = Baik)
      for (int i = 1; i < controller.totalQuestions; i++) {
        controller.nextQuestion();
        expect(controller.currentQuestionNumber, equals(i + 1));
        final int correctIdx = controller.currentQuestion.correctIndex;
        if (i <= 6) {
          controller.submitAnswer((correctIdx + 1) % 4);
        } else {
          controller.submitAnswer(correctIdx);
        }
      }

      controller.nextQuestion();
      expect(controller.stage, equals(QuizStage.completed));
      expect(controller.summary.correctCount, equals(24));
      expect(controller.summary.wrongCount, equals(6));
      expect(controller.summary.score, equals(80));
      expect(controller.summary.grade, equals(QuizGrade.good));

      // Ulangi kuis harus mereset nomor soal, jawaban, dan skor ke awal
      controller.restartQuiz();
      expect(controller.stage, equals(QuizStage.active));
      expect(controller.currentIndex, equals(0));
      expect(controller.currentQuestionNumber, equals(1));
      expect(controller.selectedOptionIndex, isNull);
      expect(controller.correctCount, equals(0));
      expect(controller.summary.records, isEmpty);
    });
  });
}

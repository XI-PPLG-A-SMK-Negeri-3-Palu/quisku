import 'package:flutter_test/flutter_test.dart';
import 'package:quizku/domain/data/question_repository.dart';
import 'package:quizku/domain/models/quiz_question.dart';
import 'package:quizku/domain/models/quiz_summary.dart';
import 'package:quizku/domain/models/quiz_topic.dart';
import 'package:quizku/domain/services/quiz_evaluator.dart';

void main() {
  group('QuestionRepository (30 Soal SMK Kelas XI)', () {
    test('menyediakan 15 soal Umum (5x3 mapel) dan 15 soal PPLG (5x3 bidang)', () {
      final List<QuizQuestion> questions = QuestionRepository.allQuestions();

      expect(questions.length, equals(30));
      expect(QuestionRepository.totalQuestionCount, equals(30));

      expect(
        questions.where((QuizQuestion q) => q.topic.isGeneral),
        hasLength(15),
      );
      expect(
        questions.where((QuizQuestion q) => q.topic.isPplg),
        hasLength(15),
      );

      expect(
        questions.where((QuizQuestion q) => q.topic == QuizTopic.indonesian),
        hasLength(5),
      );
      expect(
        questions.where((QuizQuestion q) => q.topic == QuizTopic.mathematics),
        hasLength(5),
      );
      expect(
        questions.where((QuizQuestion q) => q.topic == QuizTopic.english),
        hasLength(5),
      );
      expect(
        questions.where((QuizQuestion q) => q.topic == QuizTopic.pplgWeb),
        hasLength(5),
      );
      expect(
        questions.where((QuizQuestion q) => q.topic == QuizTopic.pplgDatabase),
        hasLength(5),
      );
      expect(
        questions.where((QuizQuestion q) => q.topic == QuizTopic.pplgApp),
        hasLength(5),
      );

      for (final QuizQuestion question in questions) {
        expect(question.options.length, equals(4));
        expect(question.correctIndex, greaterThanOrEqualTo(0));
        expect(question.correctIndex, lessThan(question.options.length));
      }
    });
  });

  group('QuizEvaluator', () {
    const QuizQuestion sampleQuestion = QuizQuestion(
      id: 'sample-1',
      topic: QuizTopic.pplgWeb,
      prompt: 'Contoh pertanyaan',
      options: <String>['A', 'B', 'C', 'D'],
      correctIndex: 2,
      explanation: 'Penjelasan contoh.',
    );

    test('mencocokkan jawaban benar, salah, dan indeks di luar batas', () {
      expect(QuizEvaluator.checkAnswer(sampleQuestion, 2), isTrue);
      expect(QuizEvaluator.checkAnswer(sampleQuestion, 0), isFalse);
      expect(QuizEvaluator.checkAnswer(sampleQuestion, -1), isFalse);
      expect(QuizEvaluator.checkAnswer(sampleQuestion, 99), isFalse);
    });

    test('menghitung skor skala 0-100 dengan benar', () {
      expect(
        QuizEvaluator.calculateScore(correctCount: 30, totalQuestions: 30),
        equals(100),
      );
      expect(
        QuizEvaluator.calculateScore(correctCount: 24, totalQuestions: 30),
        equals(80),
      );
      expect(
        QuizEvaluator.calculateScore(correctCount: 15, totalQuestions: 30),
        equals(50),
      );
      expect(
        QuizEvaluator.calculateScore(correctCount: 0, totalQuestions: 30),
        equals(0),
      );
      expect(
        QuizEvaluator.calculateScore(correctCount: 0, totalQuestions: 0),
        equals(0),
      );
    });

    test('menentukan kriteria penilaian sesuai rasio jawaban benar', () {
      expect(
        QuizEvaluator.resolveGrade(correctCount: 26, totalQuestions: 30),
        equals(QuizGrade.excellent),
      );
      expect(
        QuizEvaluator.resolveGrade(correctCount: 24, totalQuestions: 30),
        equals(QuizGrade.good),
      );
      expect(
        QuizEvaluator.resolveGrade(correctCount: 18, totalQuestions: 30),
        equals(QuizGrade.fair),
      );
      expect(
        QuizEvaluator.resolveGrade(correctCount: 12, totalQuestions: 30),
        equals(QuizGrade.needsPractice),
      );
    });
  });
}

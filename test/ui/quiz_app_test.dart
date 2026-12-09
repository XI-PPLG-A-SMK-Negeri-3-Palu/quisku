import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quizku/app/app.dart';
import 'package:quizku/domain/data/question_repository.dart';
import 'package:quizku/domain/models/quiz_question.dart';

void main() {
  testWidgets(
    'alur lengkap Quizku: beranda -> 30 soal SMK XI -> umpan balik -> skor akhir -> ulangi kuis',
    (WidgetTester tester) async {
      await tester.pumpWidget(const QuizkuApp());
      await tester.pumpAndSettle();

      expect(find.textContaining('Quizku', findRichText: true), findsOneWidget);
      expect(find.text('30 Soal Pilihan Ganda'), findsOneWidget);

      final Finder startButton = find.byKey(const Key('start_quiz_button'));
      await tester.ensureVisible(startButton);
      await tester.tap(startButton);
      await tester.pumpAndSettle();

      final List<QuizQuestion> questions = QuestionRepository.allQuestions();
      expect(questions.length, equals(30));

      for (int i = 0; i < questions.length; i++) {
        expect(
          find.text('Soal ${i + 1} dari ${questions.length}'),
          findsOneWidget,
        );
        expect(find.text(questions[i].prompt), findsOneWidget);

        final bool answerCorrectly = i >= 6;
        final int chosenIndex = answerCorrectly
            ? questions[i].correctIndex
            : (questions[i].correctIndex + 1) % questions[i].options.length;

        final Finder optionFinder = find.byKey(Key('option_$chosenIndex'));
        await tester.ensureVisible(optionFinder);
        await tester.tap(optionFinder);
        await tester.pumpAndSettle();

        expect(
          find.textContaining(
            answerCorrectly ? 'Jawaban Benar' : 'Jawaban Salah · Jawaban tepat:',
          ),
          findsOneWidget,
        );

        final Finder nextButton = find.byKey(const Key('next_question_button'));
        await tester.ensureVisible(nextButton);
        await tester.tap(nextButton);
        await tester.pumpAndSettle();
      }

      expect(find.text('RINGKASAN SKOR AKHIR · QUIZKU'), findsOneWidget);
      expect(find.byKey(const Key('result_score_value')), findsOneWidget);
      expect(find.text('80'), findsOneWidget);
      expect(find.text('Baik'), findsOneWidget);

      expect(find.byType(Divider), findsNWidgets(29));

      final Finder restartButton = find.byKey(const Key('restart_quiz_button'));
      await tester.ensureVisible(restartButton);
      await tester.tap(restartButton);
      await tester.pumpAndSettle();

      expect(find.text('Soal 1 dari 30'), findsOneWidget);
      expect(find.byKey(const Key('feedback_banner')), findsNothing);
    },
  );
}

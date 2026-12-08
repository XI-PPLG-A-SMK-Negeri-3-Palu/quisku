import 'quiz_topic.dart';

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.topic,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  }) : assert(
         correctIndex >= 0,
         'correctIndex tidak boleh bernilai negatif.',
       );

  final String id;
  final QuizTopic topic;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  bool isCorrectChoice(int selectedIndex) => selectedIndex == correctIndex;

  String get correctOptionText => options[correctIndex];
}

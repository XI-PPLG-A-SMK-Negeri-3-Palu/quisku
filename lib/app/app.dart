import 'package:flutter/material.dart';

import '../state/quiz_controller.dart';
import '../ui/screens/quiz_screen.dart';
import 'theme/app_theme.dart';

class QuizkuApp extends StatefulWidget {
  const QuizkuApp({super.key, this.controller});

  final QuizController? controller;

  @override
  State<QuizkuApp> createState() => _QuizkuAppState();
}

class _QuizkuAppState extends State<QuizkuApp> {
  late final QuizController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? QuizController();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quizku',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: QuizScreen(controller: _controller),
    );
  }
}

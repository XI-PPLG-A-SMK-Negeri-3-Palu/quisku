import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';
import '../../domain/data/question_repository.dart';

class QuizHomeView extends StatefulWidget {
  const QuizHomeView({super.key, required this.onStartQuiz});

  final VoidCallback onStartQuiz;

  @override
  State<QuizHomeView> createState() => _QuizHomeViewState();
}

class _QuizHomeViewState extends State<QuizHomeView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;
  bool _hasStartedAnimation = false;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: AppMotion.initialEntrance,
    );
    final CurvedAnimation curved = CurvedAnimation(
      parent: _entranceController,
      curve: AppMotion.standard,
    );
    _fadeAnimation = curved;
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, AppMotion.verticalTravel),
      end: Offset.zero,
    ).animate(curved);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hasStartedAnimation) {
      _hasStartedAnimation = true;
      if (MediaQuery.disableAnimationsOf(context)) {
        _entranceController.value = 1.0;
      } else {
        _entranceController.forward();
      }
    }
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int totalQuestions = QuestionRepository.totalQuestionCount;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return SingleChildScrollView(
          primary: false,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: (constraints.maxHeight - 64).clamp(
                0.0,
                double.infinity,
              ),
            ),
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    RichText(
                      text: const TextSpan(
                        text: 'Quizku',
                        style: AppTypography.brandWordmark,
                        children: <InlineSpan>[
                          TextSpan(
                            text: '.',
                            style: TextStyle(color: AppColors.primary),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Latihan pilihan ganda terstruktur untuk mengasah pemahaman mata pelajaran umum dan kejuruan PPLG dengan umpan balik langsung di setiap soal.',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.inkSecondary,
                        height: 1.65,
                      ),
                    ),
                    const SizedBox(height: 32),
                    _FeatureHighlightRow(
                      icon: Icons.format_list_numbered_rounded,
                      title: '$totalQuestions Soal Pilihan Ganda',
                      subtitle: '15 Mata Pelajaran Umum · 15 Kejuruan PPLG',
                    ),
                    const SizedBox(height: 24),
                    const _FeatureHighlightRow(
                      icon: Icons.school_outlined,
                      title: 'Standar SMK Kelas XI',
                      subtitle:
                          'B. Indonesia, Matematika, B. Inggris, Web, Basis Data & Aplikasi',
                    ),
                    const SizedBox(height: 24),
                    const _FeatureHighlightRow(
                      icon: Icons.verified_outlined,
                      title: 'Umpan Balik & Evaluasi Akhir',
                      subtitle:
                          'Pembahasan langsung tiap jawaban beserta ringkasan skor',
                    ),
                    const SizedBox(height: 36),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        key: const Key('start_quiz_button'),
                        onPressed: widget.onStartQuiz,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Text('Mulai Kuis'),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward_rounded, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FeatureHighlightRow extends StatelessWidget {
  const _FeatureHighlightRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.blushWash,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Icon(icon, size: 18, color: AppColors.primaryDeep),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.inkPrimary,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12.8,
                  color: AppColors.inkSecondary,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

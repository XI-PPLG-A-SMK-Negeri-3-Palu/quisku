import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';
import '../../domain/models/quiz_summary.dart';

class QuizResultView extends StatefulWidget {
  const QuizResultView({
    super.key,
    required this.summary,
    required this.onRestartQuiz,
    required this.onReturnHome,
  });

  final QuizSummary summary;
  final VoidCallback onRestartQuiz;
  final VoidCallback onReturnHome;

  @override
  State<QuizResultView> createState() => _QuizResultViewState();
}

class _QuizResultViewState extends State<QuizResultView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _scrollController.hasClients && _scrollController.offset != 0) {
        _scrollController.jumpTo(0);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final QuizSummary summary = widget.summary;

    return SingleChildScrollView(
      controller: _scrollController,
      primary: false,
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const Text(
            'RINGKASAN SKOR AKHIR · QUIZKU',
            style: AppTypography.kicker,
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: <Widget>[
              Text(
                '${summary.score}',
                key: const Key('result_score_value'),
                style: AppTypography.scoreDisplay,
              ),
              const SizedBox(width: 8),
              const Text(
                '/ 100',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: AppColors.inkMuted,
                  fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            summary.grade.label,
            key: const Key('result_grade_label'),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryDeep,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            summary.grade.message,
            style: const TextStyle(
              fontSize: 14.5,
              color: AppColors.inkSecondary,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 24),
          // Metrik bersih menyatu langsung di atas kanvas (tanpa kotak putih maupun garis atas-bawah)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: _MetricTile(
                    label: 'Total Soal',
                    value: '${summary.totalQuestions}',
                    valueColor: AppColors.inkPrimary,
                  ),
                ),
                Container(width: 1, height: 30, color: AppColors.hairline),
                Expanded(
                  child: _MetricTile(
                    label: 'Benar',
                    value: '${summary.correctCount}',
                    valueColor: AppColors.success,
                  ),
                ),
                Container(width: 1, height: 30, color: AppColors.hairline),
                Expanded(
                  child: _MetricTile(
                    label: 'Salah',
                    value: '${summary.wrongCount}',
                    valueColor: AppColors.error,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            key: const Key('restart_quiz_button'),
            onPressed: widget.onRestartQuiz,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(Icons.refresh_rounded, size: 18),
                SizedBox(width: 8),
                Text('Ulangi Kuis'),
              ],
            ),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            key: const Key('return_home_button'),
            onPressed: widget.onReturnHome,
            child: const Text('Kembali ke Beranda'),
          ),
          const SizedBox(height: 30),
          const Text('TINJAUAN JAWABAN', style: AppTypography.kicker),
          const SizedBox(height: 6),
          // Garis pemisah hanya di antara soal (tidak ada di bawah judul maupun soal terakhir)
          for (int i = 0; i < summary.records.length; i++) ...<Widget>[
            _ReviewRow(number: i + 1, record: summary.records[i]),
            if (i < summary.records.length - 1)
              const Divider(height: 1, thickness: 1, color: AppColors.hairline),
          ],
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: valueColor,
            fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12.5,
            color: AppColors.inkSecondary,
          ),
        ),
      ],
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({required this.number, required this.record});

  final int number;
  final AnswerRecord record;

  @override
  Widget build(BuildContext context) {
    final bool isCorrect = record.isCorrect;
    final String formattedNumber = number.toString().padLeft(2, '0');

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 28,
            child: Text(
              formattedNumber,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: AppColors.inkMuted,
                fontFeatures: <FontFeature>[FontFeature.tabularFigures()],
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  record.question.prompt,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.inkPrimary,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Jawabanmu: ${record.selectedOptionText}',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: isCorrect ? AppColors.success : AppColors.error,
                  ),
                ),
                if (!isCorrect) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    'Jawaban tepat: ${record.question.correctOptionText}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.inkSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          Icon(
            isCorrect ? Icons.check_rounded : Icons.close_rounded,
            size: 18,
            color: isCorrect ? AppColors.success : AppColors.error,
          ),
        ],
      ),
    );
  }
}

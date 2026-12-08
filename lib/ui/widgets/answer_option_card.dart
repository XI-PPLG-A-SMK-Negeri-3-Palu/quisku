import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';

enum AnswerOptionVisualState { neutral, correct, wrong, dimmed }

class AnswerOptionCard extends StatefulWidget {
  const AnswerOptionCard({
    super.key,
    required this.index,
    required this.label,
    required this.state,
    required this.onTap,
  });

  final int index;
  final String label;
  final AnswerOptionVisualState state;
  final VoidCallback? onTap;

  @override
  State<AnswerOptionCard> createState() => _AnswerOptionCardState();
}

class _AnswerOptionCardState extends State<AnswerOptionCard> {
  static const List<String> _letters = <String>['A', 'B', 'C', 'D', 'E'];
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final String letter = widget.index < _letters.length
        ? _letters[widget.index]
        : '${widget.index + 1}';

    final bool canInteract = widget.onTap != null;
    final bool highlightHover = canInteract && _isHovered;

    final Color backgroundColor;
    final Color borderColor;
    final double borderWidth;
    final Color indicatorColor;
    final Color textColor;
    final IconData? statusIcon;

    switch (widget.state) {
      case AnswerOptionVisualState.neutral:
        backgroundColor = highlightHover
            ? AppColors.blushWash
            : AppColors.surface;
        borderColor = highlightHover ? AppColors.primary : AppColors.hairline;
        borderWidth = highlightHover ? 1.2 : 1.0;
        indicatorColor = highlightHover
            ? AppColors.primaryDeep
            : AppColors.inkMuted;
        textColor = AppColors.inkPrimary;
        statusIcon = null;
      case AnswerOptionVisualState.correct:
        backgroundColor = AppColors.successSoft;
        borderColor = AppColors.success;
        borderWidth = 1.4;
        indicatorColor = AppColors.success;
        textColor = AppColors.inkPrimary;
        statusIcon = Icons.check_rounded;
      case AnswerOptionVisualState.wrong:
        backgroundColor = AppColors.errorSoft;
        borderColor = AppColors.error;
        borderWidth = 1.4;
        indicatorColor = AppColors.error;
        textColor = AppColors.inkPrimary;
        statusIcon = Icons.close_rounded;
      case AnswerOptionVisualState.dimmed:
        backgroundColor = AppColors.surface;
        borderColor = AppColors.hairline;
        borderWidth = 1.0;
        indicatorColor = AppColors.inkMuted;
        textColor = AppColors.inkMuted;
        statusIcon = null;
    }

    return MouseRegion(
      cursor: canInteract ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(10),
          splashColor: AppColors.blushWash,
          highlightColor: AppColors.blushWash,
          child: AnimatedContainer(
            duration: AppMotion.fast,
            curve: AppMotion.standard,
            constraints: const BoxConstraints(minHeight: 56),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: borderColor, width: borderWidth),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                SizedBox(
                  width: 24,
                  child: statusIcon != null
                      ? Icon(statusIcon, size: 18, color: indicatorColor)
                      : Text(
                          letter,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                            color: indicatorColor,
                          ),
                        ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.label,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: widget.state == AnswerOptionVisualState.correct ||
                              widget.state == AnswerOptionVisualState.wrong
                          ? FontWeight.w600
                          : FontWeight.w500,
                      color: textColor,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

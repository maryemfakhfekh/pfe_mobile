// lib/features/encadrant/widgets/evaluation/evaluation_score_card.dart

import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class EvaluationScoreCard extends StatelessWidget {
  final double note;
  final String appreciation;
  final ValueChanged<double> onChanged;

  const EvaluationScoreCard({
    super.key,
    required this.note,
    required this.appreciation,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLG),
        border: Border.all(color: AppTheme.border),
        boxShadow: AppTheme.shadowSM,
      ),
      child: Column(
        children: [
          _NoteDisplay(note: note),
          const SizedBox(height: 8),
          _AppreciationBadge(appreciation: appreciation),
          const SizedBox(height: 20),
          _NoteSlider(note: note, onChanged: onChanged),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('0', style: Theme.of(context).textTheme.labelSmall),
                Text('20', style: Theme.of(context).textTheme.labelSmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NoteDisplay extends StatelessWidget {
  final double note;
  const _NoteDisplay({required this.note});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          note.toStringAsFixed(1),
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 56,
            fontWeight: FontWeight.w900,
            color: AppTheme.primary,
            letterSpacing: -3,
            height: 1,
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text(
            ' /20',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: AppTheme.textSecond,
            ),
          ),
        ),
      ],
    );
  }
}

class _AppreciationBadge extends StatelessWidget {
  final String appreciation;
  const _AppreciationBadge({required this.appreciation});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.darkSoft,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border),
      ),
      child: Text(
        appreciation,
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppTheme.dark,
        ),
      ),
    );
  }
}

class _NoteSlider extends StatelessWidget {
  final double note;
  final ValueChanged<double> onChanged;
  const _NoteSlider({required this.note, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        activeTrackColor: AppTheme.primary,
        inactiveTrackColor: AppTheme.border,
        thumbColor: AppTheme.primary,
        overlayColor: AppTheme.primary.withOpacity(0.1),
        trackHeight: 6,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
      ),
      child: Slider(
        value: note,
        min: 0,
        max: 20,
        divisions: 40,
        onChanged: onChanged,
      ),
    );
  }
}
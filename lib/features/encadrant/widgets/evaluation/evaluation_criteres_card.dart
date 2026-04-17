// lib/features/encadrant/widgets/evaluation/evaluation_criteres_card.dart

import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class EvaluationCriteresCard extends StatelessWidget {
  final Map<String, double> criteres;
  final void Function(String name, double value) onCritereChanged;

  const EvaluationCriteresCard({
    super.key,
    required this.criteres,
    required this.onCritereChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLG),
        border: Border.all(color: AppTheme.border),
        boxShadow: AppTheme.shadowSM,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Évaluation par critère',
            style: Theme.of(context)
                .textTheme
                .titleMedium!
                .copyWith(color: AppTheme.textDark),
          ),
          const SizedBox(height: 4),
          Text(
            'Notez chaque critère de 0 à 5',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          ...criteres.entries.map(
                (e) => _CriterePicker(
              name: e.key,
              value: e.value,
              onChanged: (v) => onCritereChanged(e.key, v),
            ),
          ),
        ],
      ),
    );
  }
}

class _CriterePicker extends StatelessWidget {
  final String name;
  final double value;
  final ValueChanged<double> onChanged;

  const _CriterePicker({
    required this.name,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall!
                    .copyWith(color: AppTheme.textDark),
              ),
              _ValueBadge(value: value),
            ],
          ),
          const SizedBox(height: 6),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppTheme.primary,
              inactiveTrackColor: AppTheme.border,
              thumbColor: AppTheme.primary,
              overlayColor: AppTheme.primary.withOpacity(0.1),
              trackHeight: 4,
              thumbShape:
              const RoundSliderThumbShape(enabledThumbRadius: 8),
            ),
            child: Slider(
              value: value,
              min: 0,
              max: 5,
              divisions: 10,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}

class _ValueBadge extends StatelessWidget {
  final double value;
  const _ValueBadge({required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 26,
      decoration: BoxDecoration(
        color: AppTheme.darkSoft,
        borderRadius: BorderRadius.circular(AppTheme.radiusSM),
        border: Border.all(color: AppTheme.border),
      ),
      child: Center(
        child: Text(
          value.toStringAsFixed(1),
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppTheme.dark,
          ),
        ),
      ),
    );
  }
}
// lib/features/encadrant/widgets/evaluation/evaluation_stagiaire_card.dart

import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/stagiaire_encadrant_model.dart';

class EvaluationStagiaireCard extends StatelessWidget {
  final StagiaireEncadrantModel stagiaire;

  const EvaluationStagiaireCard({super.key, required this.stagiaire});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLG),
        border: Border.all(color: AppTheme.border),
        boxShadow: AppTheme.shadowSM,
      ),
      child: Row(
        children: [
          _Avatar(initials: stagiaire.initials),
          const SizedBox(width: 12),
          Expanded(
            child: _Info(
              nomComplet: stagiaire.nomComplet,
              sujetTitre: stagiaire.sujetTitre,
            ),
          ),
          const _StagiaireBadge(),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String initials;
  const _Avatar({required this.initials});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: AppTheme.dark,
        borderRadius: BorderRadius.circular(AppTheme.radiusMD),
      ),
      child: Center(
        child: Text(
          initials,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w800,
            fontFamily: 'Poppins',
          ),
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final String nomComplet;
  final String sujetTitre;
  const _Info({required this.nomComplet, required this.sujetTitre});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          nomComplet,
          style: Theme.of(context)
              .textTheme
              .titleMedium!
              .copyWith(color: AppTheme.textDark),
        ),
        Text(
          sujetTitre,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _StagiaireBadge extends StatelessWidget {
  const _StagiaireBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.primarySoft,
        borderRadius: BorderRadius.circular(AppTheme.radiusSM),
        border: Border.all(color: AppTheme.primary.withOpacity(0.3)),
      ),
      child: const Text(
        'Stagiaire',
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: AppTheme.primary,
        ),
      ),
    );
  }
}
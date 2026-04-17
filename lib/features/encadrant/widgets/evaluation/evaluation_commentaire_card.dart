// lib/features/encadrant/widgets/evaluation/evaluation_commentaire_card.dart

import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class EvaluationCommentaireCard extends StatelessWidget {
  final TextEditingController controller;

  const EvaluationCommentaireCard({
    super.key,
    required this.controller,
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
            "Commentaire d'évaluation",
            style: Theme.of(context)
                .textTheme
                .titleMedium!
                .copyWith(color: AppTheme.textDark),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.send_rounded,
                  size: 12, color: AppTheme.textLight),
              const SizedBox(width: 5),
              Text(
                'Sera transmis au RH',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: controller,
            maxLines: 5,
            validator: (v) =>
            (v == null || v.trim().length < 20)
                ? 'Minimum 20 caractères requis'
                : null,
            style: Theme.of(context).textTheme.bodyMedium,
            decoration: const InputDecoration(
              hintText:
              "Points forts, axes d'amélioration, bilan général...",
              contentPadding: EdgeInsets.all(14),
            ),
          ),
        ],
      ),
    );
  }
}
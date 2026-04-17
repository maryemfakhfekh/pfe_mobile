// lib/features/encadrant/widgets/mes_stagiaires/stagiaires_empty.dart

import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class StagiairesEmpty extends StatelessWidget {
  const StagiairesEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppTheme.darkSoft,
              borderRadius: BorderRadius.circular(AppTheme.radiusXL),
            ),
            child: const Icon(
              Icons.people_outline_rounded,
              size: 40,
              color: AppTheme.dark,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Aucun stagiaire trouvé',
            style: Theme.of(context)
                .textTheme
                .titleLarge!
                .copyWith(color: AppTheme.textDark),
          ),
          const SizedBox(height: 6),
          Text(
            'Aucun stagiaire ne correspond\nà votre recherche',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
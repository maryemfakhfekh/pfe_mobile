// lib/features/encadrant/widgets/mes_stagiaires/stagiaires_search_bar.dart

import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class StagiairesSearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const StagiairesSearchBar({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(AppTheme.radiusMD),
          border: Border.all(color: AppTheme.border),
        ),
        child: TextField(
          onChanged: onChanged,
          style: Theme.of(context).textTheme.bodyMedium,
          decoration: const InputDecoration(
            hintText: 'Rechercher un stagiaire...',
            prefixIcon: Icon(
              Icons.search_rounded,
              color: AppTheme.textLight,
              size: 20,
            ),
            border: InputBorder.none,
            contentPadding:
            EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }
}
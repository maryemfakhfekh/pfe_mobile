// lib/features/encadrant/widgets/accueil/accueil_stagiaire_card.dart

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/stagiaire_encadrant_model.dart';

class AccueilStagiaireCard extends StatelessWidget {
  final StagiaireEncadrantModel s;
  const AccueilStagiaireCard({super.key, required this.s});

  @override
  Widget build(BuildContext context) {
    final pct = (s.progressionGlobale * 100).toInt();
    return GestureDetector(
      onTap: () => context.router.push(DetailStagiaireRoute(stagiaire: s)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(AppTheme.radiusLG),
          boxShadow: AppTheme.shadowSM,
          border: Border.all(color: AppTheme.border),
        ),
        child: Column(children: [
          Row(children: [
            Container(
              width: 44, height: 44,
              decoration: const BoxDecoration(
                  color: AppTheme.dark, shape: BoxShape.circle),
              child: Center(
                child: Text(s.initials,
                    style: const TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w800)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Flexible(
                      child: Text(s.nomComplet,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge!
                              .copyWith(color: AppTheme.textDark)),
                    ),
                    const SizedBox(width: 6),
                    Container(
                        width: 7, height: 7,
                        decoration: const BoxDecoration(
                            color: AppTheme.success, shape: BoxShape.circle)),
                  ]),
                  Text(s.sujetTitre,
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            Text('$pct%',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: AppTheme.primary, fontWeight: FontWeight.w800)),
          ]),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: s.progressionGlobale,
              backgroundColor: AppTheme.border,
              color: AppTheme.primary,
              minHeight: 5,
            ),
          ),
          const SizedBox(height: 8),
          Row(children: [
            const Icon(Icons.check_circle_outline_rounded,
                size: 13, color: AppTheme.success),
            const SizedBox(width: 4),
            Text('${s.tachesTerminees}/${s.tachesTotales} tâches',
                style: Theme.of(context).textTheme.labelSmall),
            const Spacer(),
            const Icon(Icons.access_time_rounded,
                size: 13, color: AppTheme.textLight),
            const SizedBox(width: 4),
            Text('${s.tachesTotales - s.tachesTerminees} restantes',
                style: Theme.of(context).textTheme.labelSmall),
          ]),
        ]),
      ),
    );
  }
}
// lib/features/encadrant/widgets/taches/tache_encadrant_card.dart

import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/stagiaire_encadrant_model.dart';
import '../../data/models/tache_encadrant_model.dart';
import 'tache_badge.dart';

class TacheEncadrantCard extends StatelessWidget {
  final TacheEncadrantModel      tache;
  final StagiaireEncadrantModel? stagiaire;
  final VoidCallback             onDelete;

  const TacheEncadrantCard({
    super.key,
    required this.tache,
    required this.stagiaire,
    required this.onDelete,
  });

  String _mois(int m) => [
    '', 'Jan', 'Fév', 'Mar', 'Avr', 'Mai',
    'Jun', 'Jul', 'Aoû', 'Sep', 'Oct', 'Nov', 'Déc',
  ][m.clamp(0, 12)];

  String _statutLabel(StatutTacheEncadrant s) => switch (s) {
    StatutTacheEncadrant.aFaire  => 'À faire',
    StatutTacheEncadrant.enCours => 'En cours',
    StatutTacheEncadrant.termine => 'Terminé',
  };

  // ✅ Cas 'critique' ajouté dans les 3 switches
  Color _prioriteColor(PrioriteTache p) => switch (p) {
    PrioriteTache.critique => const Color(0xFF7C3AED), // violet
    PrioriteTache.haute    => AppTheme.error,
    PrioriteTache.moyenne  => AppTheme.primary,
    PrioriteTache.basse    => AppTheme.success,
  };

  Color _prioriteBg(PrioriteTache p) => switch (p) {
    PrioriteTache.critique => const Color(0xFFF5F3FF), // violet soft
    PrioriteTache.haute    => const Color(0xFFFEF2F2),
    PrioriteTache.moyenne  => AppTheme.primarySoft,
    PrioriteTache.basse    => AppTheme.successSoft,
  };

  IconData _prioriteIcon(PrioriteTache p) => switch (p) {
    PrioriteTache.critique => Icons.priority_high_rounded,
    PrioriteTache.haute    => Icons.keyboard_double_arrow_up_rounded,
    PrioriteTache.moyenne  => Icons.drag_handle_rounded,
    PrioriteTache.basse    => Icons.keyboard_double_arrow_down_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final t      = tache;
    final nom    = stagiaire?.nomComplet ?? '...';
    final pColor = _prioriteColor(t.priorite);
    final pBg    = _prioriteBg(t.priorite);
    final pIcon  = _prioriteIcon(t.priorite);

    final dotColor = switch (t.statut) {
      StatutTacheEncadrant.termine => AppTheme.success,
      StatutTacheEncadrant.enCours => AppTheme.primary,
      _                            => AppTheme.textLight,
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLG),
        boxShadow: AppTheme.shadowSM,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Container(
                width: 10, height: 10,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Expanded(
                      child: Text(
                        t.titre,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium!
                            .copyWith(
                          color: AppTheme.textDark,
                          fontWeight: FontWeight.w700,
                          decoration: t.statut ==
                              StatutTacheEncadrant.termine
                              ? TextDecoration.lineThrough
                              : null,
                          decorationColor: AppTheme.textSecond,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: onDelete,
                      child: const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(Icons.more_vert_rounded,
                            size: 18, color: AppTheme.textLight),
                      ),
                    ),
                  ]),
                  if (t.description.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      t.description,
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      TacheBadge(
                        label: _statutLabel(t.statut),
                        color: dotColor,
                        bg:    dotColor.withOpacity(0.10),
                        icon: t.statut == StatutTacheEncadrant.termine
                            ? Icons.check_circle_outline_rounded
                            : t.statut == StatutTacheEncadrant.enCours
                            ? Icons.timelapse_rounded
                            : Icons.radio_button_unchecked_rounded,
                      ),
                      TacheBadge(
                        label: t.priorite.uiLabel,
                        color: pColor,
                        bg:    pBg,
                        icon:  pIcon,
                      ),
                      TacheBadge(
                        label: nom.split(' ').first,
                        color: AppTheme.dark,
                        bg:    AppTheme.darkSoft,
                        icon:  Icons.person_outline_rounded,
                      ),
                      if (t.dateEcheance != null)
                        Text(
                          '${t.dateEcheance!.day} ${_mois(t.dateEcheance!.month)}',
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall!
                              .copyWith(color: AppTheme.textSecond),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
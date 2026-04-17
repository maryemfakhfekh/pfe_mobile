// lib/features/encadrant/widgets/mes_stagiaires/stagiaire_card.dart

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/stagiaire_encadrant_model.dart';

class StagiaireCard extends StatefulWidget {
  final StagiaireEncadrantModel stagiaire;

  const StagiaireCard({super.key, required this.stagiaire});

  @override
  State<StagiaireCard> createState() => _StagiaireCardState();
}

class _StagiaireCardState extends State<StagiaireCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.stagiaire;
    final pct = (s.progressionGlobale * 100).toInt();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLG),
        border: Border.all(color: AppTheme.border),
        boxShadow: AppTheme.shadowSM,
      ),
      child: Column(
        children: [
          // ── Ligne principale cliquable ────────────
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: _StagiaireCardHeader(
                stagiaire: s,
                pct: pct,
                expanded: _expanded,
              ),
            ),
          ),

          // ── Badges ────────────────────────────────
          _StagiaireCardBadges(stagiaire: s),

          // ── Détails expandables ───────────────────
          if (_expanded) ...[
            Container(height: 1, color: AppTheme.borderLight),
            _StagiaireCardDetails(stagiaire: s),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Header : avatar + nom + cercle progression
// ─────────────────────────────────────────────
class _StagiaireCardHeader extends StatelessWidget {
  final StagiaireEncadrantModel stagiaire;
  final int pct;
  final bool expanded;

  const _StagiaireCardHeader({
    required this.stagiaire,
    required this.pct,
    required this.expanded,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Avatar(initials: stagiaire.initials),
        const SizedBox(width: 12),
        Expanded(
          child: _NameBlock(
            nomComplet: stagiaire.nomComplet,
            sujetTitre: stagiaire.sujetTitre,
          ),
        ),
        _ProgressCircle(pct: pct, progression: stagiaire.progressionGlobale),
        const SizedBox(width: 8),
        Icon(
          expanded
              ? Icons.keyboard_arrow_up_rounded
              : Icons.keyboard_arrow_down_rounded,
          color: AppTheme.textLight,
          size: 20,
        ),
      ],
    );
  }
}

class _Avatar extends StatelessWidget {
  final String initials;
  const _Avatar({required this.initials});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: AppTheme.dark,
        borderRadius: BorderRadius.circular(AppTheme.radiusMD),
      ),
      child: Center(
        child: Text(
          initials,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class _NameBlock extends StatelessWidget {
  final String nomComplet;
  final String sujetTitre;
  const _NameBlock({required this.nomComplet, required this.sujetTitre});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              nomComplet,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge!
                  .copyWith(color: AppTheme.textDark),
            ),
            const SizedBox(width: 6),
            Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: AppTheme.success,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          sujetTitre,
          style: Theme.of(context).textTheme.bodySmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _ProgressCircle extends StatelessWidget {
  final int pct;
  final double progression;
  const _ProgressCircle({required this.pct, required this.progression});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: progression,
            strokeWidth: 4,
            backgroundColor: AppTheme.border,
            color: AppTheme.primary,
          ),
          Text(
            '$pct%',
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 9,
              fontWeight: FontWeight.w800,
              color: AppTheme.textDark,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Badges : statut + compteur tâches + rapport
// ─────────────────────────────────────────────
class _StagiaireCardBadges extends StatelessWidget {
  final StagiaireEncadrantModel stagiaire;
  const _StagiaireCardBadges({required this.stagiaire});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
      child: Row(
        children: [
          Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.primarySoft,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: AppTheme.primary.withValues(alpha: 0.3)),
            ),
            child: const Text(
              'En bonne voie',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppTheme.primary,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Row(
            children: [
              const Icon(Icons.check_circle_outline_rounded,
                  size: 13, color: AppTheme.success),
              const SizedBox(width: 4),
              Text(
                '${stagiaire.tachesTerminees}/${stagiaire.tachesTotales}',
                style: Theme.of(context)
                    .textTheme
                    .labelSmall!
                    .copyWith(color: AppTheme.textSecond),
              ),
            ],
          ),
          if (stagiaire.rapportDepose) ...[
            const SizedBox(width: 10),
            Row(
              children: [
                const Icon(Icons.description_outlined,
                    size: 13, color: AppTheme.textSecond),
                const SizedBox(width: 4),
                Text(
                  'Rapport',
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall!
                      .copyWith(color: AppTheme.textSecond),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Détails : infos + boutons Message / Détail
// ─────────────────────────────────────────────
class _StagiaireCardDetails extends StatelessWidget {
  final StagiaireEncadrantModel stagiaire;
  const _StagiaireCardDetails({required this.stagiaire});

  @override
  Widget build(BuildContext context) {
    final s = stagiaire;
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _InfoRow(
            context: context,
            icon: Icons.school_outlined,
            label: 'École',
            value: s.filiere,
          ),
          _InfoRow(
            context: context,
            icon: Icons.calendar_today_outlined,
            label: 'Période',
            value: '${s.dateDebut} — ${s.dateFin ?? "En cours"}',
          ),
          _InfoRow(
            context: context,
            icon: Icons.email_outlined,
            label: 'Email',
            value: s.email,
          ),
          const SizedBox(height: 14),
          _ActionButtons(stagiaire: s),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final BuildContext context;
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.context,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 14, color: AppTheme.textLight),
          const SizedBox(width: 8),
          Text('$label :  ',
              style: Theme.of(context).textTheme.bodySmall),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context)
                  .textTheme
                  .labelMedium!
                  .copyWith(color: AppTheme.textDark),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  final StagiaireEncadrantModel stagiaire;
  const _ActionButtons({required this.stagiaire});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ActionBtn(
            label: 'Message',
            icon: Icons.chat_bubble_outline_rounded,
            color: AppTheme.primary,
            onTap: () => context.router
                .push(EncadrantChatRoute(stagiaire: stagiaire)),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _ActionBtn(
            label: 'Détail',
            icon: Icons.person_outline_rounded,
            color: AppTheme.dark,
            onTap: () => context.router
                .push(DetailStagiaireRoute(stagiaire: stagiaire)),
          ),
        ),
      ],
    );
  }
}

class _ActionBtn extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionBtn({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 14),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
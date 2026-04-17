import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/stagiaire_encadrant_model.dart';
import '../../data/models/evaluation_model.dart';

class StagiaireProfilCard extends StatelessWidget {
  final StagiaireEncadrantModel stagiaire;
  final double progress;
  final int totalTaches;
  final EvaluationModel? evaluation;
  const StagiaireProfilCard({
    super.key,
    required this.stagiaire,
    required this.progress,
    required this.totalTaches,
    this.evaluation,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLG),
        boxShadow: AppTheme.shadowSM,
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(children: [
        Row(children: [
          _Avatar(initials: stagiaire.initials),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _FiliereBadge(filiere: stagiaire.filiere),
                const SizedBox(height: 5),
                Text('Début : ${stagiaire.dateDebut}',
                    style: Theme.of(context).textTheme.labelSmall),
              ],
            ),
          ),
          if (evaluation != null) _NoteBadge(note: evaluation!.noteFinale),
        ]),
        const SizedBox(height: 12),
        _ProgressRow(progress: progress, totalTaches: totalTaches, context: context),
        const SizedBox(height: 6),
        _ProgressBar(progress: progress),
      ]),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String initials;
  const _Avatar({required this.initials});

  @override
  Widget build(BuildContext context) => Container(
    width: 48, height: 48,
    decoration: BoxDecoration(
      color: AppTheme.dark,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Center(
      child: Text(initials,
          style: const TextStyle(
              fontFamily: 'Poppins', color: Colors.white,
              fontSize: 18, fontWeight: FontWeight.w900)),
    ),
  );
}

class _FiliereBadge extends StatelessWidget {
  final String filiere;
  const _FiliereBadge({required this.filiere});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: AppTheme.darkSoft,
      borderRadius: BorderRadius.circular(6),
      border: Border.all(color: AppTheme.border),
    ),
    child: Text(filiere,
        style: const TextStyle(
            fontFamily: 'Poppins', fontSize: 11,
            fontWeight: FontWeight.w600, color: AppTheme.dark)),
  );
}

class _NoteBadge extends StatelessWidget {
  final double note;
  const _NoteBadge({required this.note});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: AppTheme.primarySoft,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: AppTheme.primary.withOpacity(0.3)),
    ),
    child: Column(children: [
      Text(note.toStringAsFixed(1),
          style: const TextStyle(
              fontFamily: 'Poppins', fontSize: 16,
              fontWeight: FontWeight.w900, color: AppTheme.primary)),
      const Text('/20',
          style: TextStyle(
              fontFamily: 'Poppins', fontSize: 9, color: AppTheme.primary)),
    ]),
  );
}

class _ProgressRow extends StatelessWidget {
  final double progress;
  final int totalTaches;
  final BuildContext context;
  const _ProgressRow({required this.progress, required this.totalTaches, required this.context});

  @override
  Widget build(_) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text('$totalTaches tâche${totalTaches > 1 ? 's' : ''} au total',
          style: Theme.of(context).textTheme.labelSmall),
      Text('${(progress * 100).toInt()}%',
          style: const TextStyle(
              fontFamily: 'Poppins', fontSize: 12,
              fontWeight: FontWeight.w700, color: AppTheme.primary)),
    ],
  );
}

class _ProgressBar extends StatelessWidget {
  final double progress;
  const _ProgressBar({required this.progress});

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(6),
    child: LinearProgressIndicator(
      value: progress,
      backgroundColor: AppTheme.border,
      color: AppTheme.primary,
      minHeight: 6,
    ),
  );
}
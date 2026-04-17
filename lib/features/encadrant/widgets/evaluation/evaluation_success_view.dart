// lib/features/encadrant/widgets/evaluation/evaluation_success_view.dart

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class EvaluationSuccessView extends StatelessWidget {
  final double note;
  final String appreciation;
  final String nomComplet;

  const EvaluationSuccessView({
    super.key,
    required this.note,
    required this.appreciation,
    required this.nomComplet,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SuccessIcon(),
            const SizedBox(height: 20),
            Text(
              'Évaluation soumise !',
              style: Theme.of(context)
                  .textTheme
                  .displaySmall!
                  .copyWith(color: AppTheme.textDark),
            ),
            const SizedBox(height: 8),
            Text(
              "L'évaluation de $nomComplet\na été transmise au RH.",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            _NoteRecap(note: note, appreciation: appreciation),
            const SizedBox(height: 28),
            _BackButton(),
          ],
        ),
      ),
    );
  }
}

class _SuccessIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 88,
      height: 88,
      decoration: BoxDecoration(
        color: AppTheme.primarySoft,
        borderRadius: BorderRadius.circular(AppTheme.radiusXL),
      ),
      child: const Icon(
        Icons.check_circle_rounded,
        size: 50,
        color: AppTheme.primary,
      ),
    );
  }
}

class _NoteRecap extends StatelessWidget {
  final double note;
  final String appreciation;
  const _NoteRecap({required this.note, required this.appreciation});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primarySoft,
        borderRadius: BorderRadius.circular(AppTheme.radiusLG),
        border: Border.all(color: AppTheme.primary.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            note.toStringAsFixed(1),
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 42,
              fontWeight: FontWeight.w900,
              color: AppTheme.primary,
              letterSpacing: -2,
            ),
          ),
          const Text(
            ' /20',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppTheme.primaryLight,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '— $appreciation',
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppTheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.router.back(),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.textDark,
          borderRadius: BorderRadius.circular(AppTheme.radiusMD),
          boxShadow: AppTheme.shadowDark,
        ),
        child: const Text(
          'Retour au profil',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
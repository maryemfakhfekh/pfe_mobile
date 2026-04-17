import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class RapportTabView extends StatelessWidget {
  final bool rapportDepose;
  const RapportTabView({super.key, required this.rapportDepose});

  @override
  Widget build(BuildContext context) =>
      rapportDepose ? _RapportDisponible() : _RapportAbsent();
}

class _RapportAbsent extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 64, height: 64,
          decoration: BoxDecoration(
            color: AppTheme.darkSoft,
            borderRadius: BorderRadius.circular(AppTheme.radiusXL),
          ),
          child: const Icon(Icons.hourglass_empty_rounded,
              size: 32, color: AppTheme.dark),
        ),
        const SizedBox(height: 14),
        Text('Rapport non déposé',
            style: Theme.of(context).textTheme.titleLarge!
                .copyWith(color: AppTheme.textDark)),
        const SizedBox(height: 6),
        Text('Le stagiaire n\'a pas encore soumis\nson rapport de stage.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall),
      ]),
    ),
  );
}

class _RapportDisponible extends StatelessWidget {
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(16, 20, 16, 40),
    children: [
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(AppTheme.radiusLG),
          boxShadow: AppTheme.shadowSM,
          border: Border.all(color: AppTheme.border),
        ),
        child: Column(children: [
          Container(
            width: 60, height: 60,
            decoration: BoxDecoration(
              color: AppTheme.successSoft,
              borderRadius: BorderRadius.circular(AppTheme.radiusMD),
            ),
            child: const Icon(Icons.picture_as_pdf_rounded,
                color: AppTheme.success, size: 30),
          ),
          const SizedBox(height: 12),
          Text('Rapport disponible',
              style: Theme.of(context).textTheme.titleLarge!
                  .copyWith(color: AppTheme.textDark)),
          const SizedBox(height: 6),
          Text('Le stagiaire a soumis son rapport',
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 13),
            decoration: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(AppTheme.radiusMD),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.visibility_rounded, color: Colors.white, size: 16),
                SizedBox(width: 8),
                Text('Consulter le rapport',
                    style: TextStyle(
                        fontFamily: 'Poppins', fontSize: 14,
                        fontWeight: FontWeight.w700, color: Colors.white)),
              ],
            ),
          ),
        ]),
      ),
    ],
  );
}
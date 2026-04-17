// lib/features/encadrant/widgets/accueil/accueil_tab.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../logic/encadrant_bloc.dart';
import '../../logic/encadrant_state.dart';
import 'accueil_header.dart';
import 'accueil_stat_card.dart';
import 'accueil_stagiaire_card.dart';

class AccueilTab extends StatelessWidget {
  final String prenom;
  final VoidCallback? onProfilTap;
  const AccueilTab({super.key, required this.prenom, this.onProfilTap});

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return BlocBuilder<EncadrantBloc, EncadrantState>(
      builder: (ctx, state) {
        final dash = state.dashboard;
        final list = state.stagiaires;
        final term  = list.fold(0, (s, x) => s + x.tachesTerminees);
        final total = list.fold(0, (s, x) => s + x.tachesTotales);
        final enCours = total - term;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(20, top + 20, 20, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AccueilHeader(prenom: prenom, onProfilTap: onProfilTap),
              const SizedBox(height: 24),
              Row(children: [
                Expanded(child: AccueilStatCard(
                  icon: Icons.check_circle_outline_rounded,
                  value: '$term', label: 'Terminées',
                  color: AppTheme.success, bgColor: AppTheme.successSoft,
                )),
                const SizedBox(width: 12),
                Expanded(child: AccueilStatCard(
                  icon: Icons.bar_chart_rounded,
                  value: '$total', label: 'Tâches assignées',
                  color: AppTheme.info, bgColor: AppTheme.infoBg,
                )),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(child: AccueilStatCard(
                  icon: Icons.timelapse_rounded,
                  value: '$enCours', label: 'En cours',
                  color: AppTheme.primary, bgColor: AppTheme.primarySoft,
                )),
                const SizedBox(width: 12),
                Expanded(child: AccueilStatCard(
                  icon: Icons.error_outline_rounded,
                  value: '${dash?.tachesEnAttente ?? 0}', label: 'En retard',
                  color: AppTheme.error, bgColor: const Color(0xFFFEF2F2),
                )),
              ]),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Mes stagiaires',
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium!
                          .copyWith(color: AppTheme.textDark)),
                  Text('${list.length} actifs',
                      style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
              const SizedBox(height: 14),
              if (state.isLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: CircularProgressIndicator(
                        color: AppTheme.primary, strokeWidth: 2),
                  ),
                )
              else if (list.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Text('Aucun stagiaire affecté',
                        style: Theme.of(context).textTheme.bodySmall),
                  ),
                )
              else
                ...list.map((s) => AccueilStagiaireCard(s: s)),
            ],
          ),
        );
      },
    );
  }
}
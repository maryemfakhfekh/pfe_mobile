// lib/features/encadrant/widgets/taches/taches_tab.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/stagiaire_encadrant_model.dart';
import '../../data/models/tache_encadrant_model.dart';
import '../../logic/encadrant_bloc.dart';
import '../../logic/encadrant_event.dart';
import '../../logic/encadrant_state.dart';
import 'tache_dialog.dart';
import 'tache_empty.dart';
import 'tache_encadrant_card.dart';
import 'tache_stat_pill.dart';

class TachesTab extends StatefulWidget {
  const TachesTab({super.key});

  @override
  State<TachesTab> createState() => _TachesTabState();
}

class _TachesTabState extends State<TachesTab> {

  @override
  void initState() {
    super.initState();
    _charger();
  }

  void _charger() {
    final bloc = context.read<EncadrantBloc>();
    if (bloc.state.stagiaires.isEmpty) {
      bloc.add(EncadrantStagiairesRequested());
    } else {
      for (final s in bloc.state.stagiaires) {
        bloc.add(EncadrantTachesRequested(s.id));
      }
    }
  }

  void _openForm(BuildContext ctx,
      List<StagiaireEncadrantModel> stagiaires) {
    if (stagiaires.isEmpty) return;
    showDialog(
      context: ctx,
      barrierDismissible: true,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(
            horizontal: 20, vertical: 60),
        child: TacheDialog(
          stagiaire: stagiaires.first,
          stagiaires: stagiaires,
          onClose: () => Navigator.pop(ctx),
        ),
      ),
    );
  }

  void _confirmDelete(
      BuildContext ctx, TacheEncadrantModel tache) {
    showDialog(
      context: ctx,
      builder: (_) => AlertDialog(
        backgroundColor: AppTheme.surface,
        shape: RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(AppTheme.radiusLG)),
        title: Text('Supprimer ?',
            style: Theme.of(ctx)
                .textTheme
                .headlineSmall!
                .copyWith(color: AppTheme.textDark)),
        content: Text('"${tache.titre}"',
            style: Theme.of(ctx).textTheme.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler',
                style: TextStyle(color: AppTheme.dark)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              ctx.read<EncadrantBloc>().add(
                  EncadrantTacheDeleted(
                      stagiaireId: tache.stagiaireId,
                      tacheId: tache.id));
            },
            child: const Text('Supprimer',
                style: TextStyle(
                    color: AppTheme.error,
                    fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;

    return BlocListener<EncadrantBloc, EncadrantState>(
      listenWhen: (p, c) =>
      p.stagiaires.length != c.stagiaires.length,
      listener: (ctx, state) {
        for (final s in state.stagiaires) {
          ctx.read<EncadrantBloc>()
              .add(EncadrantTachesRequested(s.id));
        }
      },
      child: BlocBuilder<EncadrantBloc, EncadrantState>(
        builder: (ctx, state) {
          final stagiaires = state.stagiaires;
          final List<TacheEncadrantModel> taches = state
              .tachesByStagiaire.values
              .expand((l) => l)
              .toList();

          final nbFaire = taches
              .where((t) =>
          t.statut == StatutTacheEncadrant.aFaire)
              .length;
          final nbCours = taches
              .where((t) =>
          t.statut == StatutTacheEncadrant.enCours)
              .length;
          final nbTermine = taches
              .where((t) =>
          t.statut == StatutTacheEncadrant.termine)
              .length;

          return Column(children: [

            // ── Header ──────────────────────────────
            Container(
              color: AppTheme.surface,
              padding: EdgeInsets.fromLTRB(
                  20, top + 18, 20, 14),
              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text('Gestion des Tâches',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(
                              color: AppTheme.textDark)),
                      const SizedBox(height: 2),
                      Text('${taches.length} tâches au total',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall),
                    ],
                  ),
                  GestureDetector(
                    onTap: () =>
                        _openForm(ctx, stagiaires),
                    child: Container(
                      width: 42, height: 42,
                      decoration: BoxDecoration(
                        color: AppTheme.primary,
                        borderRadius: BorderRadius.circular(
                            AppTheme.radiusMD),
                        boxShadow: AppTheme.shadowOrange,
                      ),
                      child: const Icon(
                          Icons.add_rounded,
                          color: Colors.white,
                          size: 22),
                    ),
                  ),
                ],
              ),
            ),

            Container(height: 1, color: AppTheme.borderLight),

            // ── Bandeau info ─────────────────────────
            Container(
              color: AppTheme.darkSoft,
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 8),
              child: Row(children: [
                const Icon(Icons.info_outline_rounded,
                    size: 14, color: AppTheme.dark),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Le statut des tâches est mis à jour par le stagiaire.',
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall!
                        .copyWith(color: AppTheme.dark),
                  ),
                ),
              ]),
            ),

            Container(height: 1, color: AppTheme.borderLight),

            // ── Stats ────────────────────────────────
            if (taches.isNotEmpty)
              Container(
                color: AppTheme.background,
                padding: const EdgeInsets.fromLTRB(
                    16, 10, 16, 10),
                child: Row(children: [
                  TacheStatPill(
                      'À faire', nbFaire, AppTheme.textLight),
                  const SizedBox(width: 8),
                  TacheStatPill(
                      'En cours', nbCours, AppTheme.primary),
                  const SizedBox(width: 8),
                  TacheStatPill(
                      'Terminé', nbTermine, AppTheme.success),
                ]),
              ),

            if (taches.isNotEmpty)
              Container(height: 1, color: AppTheme.borderLight),

            // ── Liste ────────────────────────────────
            Expanded(
              child: state.isLoading
                  ? const Center(
                  child: CircularProgressIndicator(
                      color: AppTheme.primary,
                      strokeWidth: 2))
                  : taches.isEmpty
                  ? const TacheEmpty()
                  : ListView.builder(
                padding: const EdgeInsets.fromLTRB(
                    16, 12, 16, 40),
                itemCount: taches.length,
                itemBuilder: (_, i) =>
                    TacheEncadrantCard(
                      tache: taches[i],
                      stagiaire: stagiaires
                          .where((s) =>
                      s.id ==
                          taches[i].stagiaireId)
                          .firstOrNull,
                      onDelete: () => _confirmDelete(
                          ctx, taches[i]),
                    ),
              ),
            ),
          ]);
        },
      ),
    );
  }
}
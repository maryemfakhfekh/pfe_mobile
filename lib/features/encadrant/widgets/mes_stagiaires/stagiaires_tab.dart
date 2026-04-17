// lib/features/encadrant/widgets/mes_stagiaires/stagiaires_tab.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../logic/encadrant_bloc.dart';
import '../../logic/encadrant_state.dart';
import 'stagiaire_card.dart';
import 'stagiaires_empty.dart';
import 'stagiaires_header.dart';
import 'stagiaires_search_bar.dart';
import 'stagiaires_stats_row.dart';

class StagiairesTab extends StatefulWidget {
  const StagiairesTab({super.key});

  @override
  State<StagiairesTab> createState() => _StagiairesTabState();
}

class _StagiairesTabState extends State<StagiairesTab> {
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;

    return BlocBuilder<EncadrantBloc, EncadrantState>(
      builder: (ctx, state) {
        final all = state.stagiaires;
        final filtered = _search.isEmpty
            ? all
            : all
            .where((s) => s.nomComplet
            .toLowerCase()
            .contains(_search.toLowerCase()))
            .toList();

        final avgProg = all.isEmpty
            ? 0
            : (all.fold(0.0, (s, x) => s + x.progressionGlobale) /
            all.length *
            100)
            .toInt();
        final terminees = all.fold(0, (s, x) => s + x.tachesTerminees);
        final aFaire = all.fold(
            0, (s, x) => s + (x.tachesTotales - x.tachesTerminees));

        return Column(children: [

          // ── Header ────────────────────────────────
          SizedBox(height: top),
          StagiairesHeader(count: all.length),

          // ── Stats ─────────────────────────────────
          if (all.isNotEmpty)
            StagiairesStatsRow(
              avgProg: avgProg,
              terminees: terminees,
              aFaire: aFaire,
            ),

          // ── Recherche ─────────────────────────────
          StagiairesSearchBar(
            onChanged: (v) => setState(() => _search = v),
          ),

          Container(height: 1, color: AppTheme.borderLight),

          // ── Liste ─────────────────────────────────
          Expanded(
            child: filtered.isEmpty
                ? const StagiairesEmpty()
                : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
              itemCount: filtered.length,
              itemBuilder: (_, i) =>
                  StagiaireCard(stagiaire: filtered[i]),
            ),
          ),
        ]);
      },
    );
  }
}
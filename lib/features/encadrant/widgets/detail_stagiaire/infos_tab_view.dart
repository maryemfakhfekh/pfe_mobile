import 'package:flutter/material.dart';
import '../../data/models/stagiaire_encadrant_model.dart';
import 'info_row.dart';

class InfosTabView extends StatelessWidget {
  final StagiaireEncadrantModel stagiaire;
  const InfosTabView({super.key, required this.stagiaire});

  @override
  Widget build(BuildContext context) {
    final s = stagiaire;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
      children: [
        InfoCard(title: 'Informations personnelles', rows: [
          InfoRow(icon: Icons.person_outline_rounded,  label: 'Nom complet', value: s.nomComplet),
          InfoRow(icon: Icons.email_outlined,           label: 'Email',       value: s.email),
          InfoRow(icon: Icons.school_outlined,          label: 'Filière',     value: s.filiere),
        ]),
        const SizedBox(height: 12),
        InfoCard(title: 'Période de stage', rows: [
          InfoRow(icon: Icons.calendar_today_outlined, label: 'Début', value: s.dateDebut),
          InfoRow(icon: Icons.event_outlined,          label: 'Fin',   value: s.dateFin ?? '—'),
        ]),
        const SizedBox(height: 12),
        InfoCard(title: 'Sujet', rows: [
          InfoRow(icon: Icons.work_outline_rounded, label: 'Titre', value: s.sujetTitre),
        ]),
        const SizedBox(height: 12),
        InfoCard(title: 'Progression', rows: [
          InfoRow(icon: Icons.checklist_rounded,      label: 'Tâches terminées', value: '${s.tachesTerminees} / ${s.tachesTotales}'),
          InfoRow(icon: Icons.description_outlined,   label: 'Rapport déposé',   value: s.rapportDepose ? 'Oui ✓' : 'Non'),
        ]),
      ],
    );
  }
}
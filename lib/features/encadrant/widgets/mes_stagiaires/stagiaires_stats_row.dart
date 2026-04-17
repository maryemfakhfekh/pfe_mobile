// lib/features/encadrant/widgets/mes_stagiaires/stagiaires_stats_row.dart

import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class StagiairesStatsRow extends StatelessWidget {
  final int avgProg;
  final int terminees;
  final int aFaire;

  const StagiairesStatsRow({
    super.key,
    required this.avgProg,
    required this.terminees,
    required this.aFaire,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Row(
        children: [
          // Card orange — avancement global
          Expanded(child: _AvancementCard(avgProg: avgProg)),
          const SizedBox(width: 10),
          // Cards blanches — terminées + à faire
          Expanded(
            child: Column(
              children: [
                _SmallStatCard(
                  icon: Icons.check_circle_outline_rounded,
                  iconColor: AppTheme.success,
                  iconBg: AppTheme.successSoft,
                  value: '$terminees',
                  label: 'Tâches terminées',
                ),
                const SizedBox(height: 8),
                _SmallStatCard(
                  icon: Icons.error_outline_rounded,
                  iconColor: AppTheme.error,
                  iconBg: const Color(0xFFFEF2F2),
                  value: '$aFaire',
                  label: 'À faire',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AvancementCard extends StatelessWidget {
  final int avgProg;
  const _AvancementCard({required this.avgProg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(AppTheme.radiusLG),
        boxShadow: AppTheme.shadowOrange,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.trending_up_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '$avgProg%',
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'Avancement global',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}

class _SmallStatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String value;
  final String label;

  const _SmallStatCard({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLG),
        border: Border.all(color: AppTheme.border),
        boxShadow: AppTheme.shadowLight,
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: iconBg,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 16),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall!
                    .copyWith(color: AppTheme.textDark),
              ),
              Text(label,
                  style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
        ],
      ),
    );
  }
}
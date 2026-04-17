// lib/features/encadrant/widgets/evaluation/evaluation_header.dart

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class EvaluationHeader extends StatelessWidget {
  const EvaluationHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.surface,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
      child: Row(
        children: [
          _BackButton(),
          const SizedBox(width: 14),
          _TitleBlock(context),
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
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: AppTheme.darkSoft,
          borderRadius: BorderRadius.circular(AppTheme.radiusSM),
          border: Border.all(color: AppTheme.border),
        ),
        child: const Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 15,
          color: AppTheme.dark,
        ),
      ),
    );
  }
}

class _TitleBlock extends StatelessWidget {
  final BuildContext parentContext;
  const _TitleBlock(this.parentContext);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Évaluation finale',
          style: Theme.of(context)
              .textTheme
              .headlineLarge!
              .copyWith(color: AppTheme.textDark),
        ),
        Text(
          'Notez le stagiaire sur 20',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
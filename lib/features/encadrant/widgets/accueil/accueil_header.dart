// lib/features/encadrant/widgets/accueil/accueil_header.dart

import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class AccueilHeader extends StatelessWidget {
  final String prenom;
  final VoidCallback? onProfilTap;
  const AccueilHeader({super.key, required this.prenom, this.onProfilTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Bonjour,',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(color: AppTheme.textSecond)),
            Text(
              prenom.isEmpty ? 'Encadrant' : prenom,
              style: Theme.of(context)
                  .textTheme
                  .displayMedium!
                  .copyWith(color: AppTheme.textDark),
            ),
          ],
        ),
        GestureDetector(
          onTap: onProfilTap,
          child: Container(
            width: 44, height: 44,
            decoration: const BoxDecoration(
              color: AppTheme.dark,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(Icons.person_rounded, color: Colors.white, size: 24),
            ),
          ),
        ),
      ],
    );
  }
}
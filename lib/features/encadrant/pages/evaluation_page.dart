// lib/features/encadrant/pages/evaluation_page.dart

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_theme.dart';
import '../data/models/stagiaire_encadrant_model.dart';
import '../logic/encadrant_bloc.dart';
import '../logic/encadrant_event.dart';
import '../widgets/evaluation/index.dart';

@RoutePage()
class EvaluationPage extends StatefulWidget {
  final StagiaireEncadrantModel stagiaire;
  const EvaluationPage({super.key, required this.stagiaire});

  @override
  State<EvaluationPage> createState() => _EvaluationPageState();
}

class _EvaluationPageState extends State<EvaluationPage> {
  double _note = 10.0;
  final _commentaireController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _submitted = false;

  final Map<String, double> _criteres = {
    'Compétences techniques': 3.0,
    'Qualité du travail': 3.0,
    'Autonomie': 3.0,
    'Communication': 3.0,
    'Respect des délais': 3.0,
  };

  @override
  void dispose() {
    _commentaireController.dispose();
    super.dispose();
  }

  String _appreciation(double note) {
    if (note >= 18) return 'Excellent';
    if (note >= 16) return 'Très bien';
    if (note >= 14) return 'Bien';
    if (note >= 12) return 'Assez bien';
    if (note >= 10) return 'Passable';
    return 'Insuffisant';
  }

  void _updateNote() {
    final total = _criteres.values.fold(0.0, (a, b) => a + b);
    final moy = (total / _criteres.length) * (20 / 5);
    setState(() => _note = double.parse(moy.toStringAsFixed(1)));
  }

  Future<void> _soumettre() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final bloc = context.read<EncadrantBloc>();
    bloc.add(EncadrantEvaluationSubmitted(
      stagiaireId: widget.stagiaire.id,
      note: _note,
      commentaire: _commentaireController.text.trim(),
    ));

    final result = await bloc.stream.firstWhere((s) => !s.isLoading);
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _submitted = result.error == null;
    });

    if (result.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
          result.error!,
          style: const TextStyle(color: Colors.white, fontFamily: 'Poppins'),
        ),
        backgroundColor: AppTheme.error,
        behavior: SnackBarBehavior.floating,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ──────────────────────────────────
            const EvaluationHeader(),
            Container(height: 1, color: AppTheme.borderLight),

            // ── Corps ────────────────────────────────────
            Expanded(
              child: _submitted
                  ? EvaluationSuccessView(
                note: _note,
                appreciation: _appreciation(_note),
                nomComplet: widget.stagiaire.nomComplet,
              )
                  : SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Carte stagiaire
                      EvaluationStagiaireCard(
                          stagiaire: widget.stagiaire),
                      const SizedBox(height: 16),

                      // Note globale + slider
                      EvaluationScoreCard(
                        note: _note,
                        appreciation: _appreciation(_note),
                        onChanged: (v) =>
                            setState(() => _note = v),
                      ),
                      const SizedBox(height: 16),

                      // Critères détaillés
                      EvaluationCriteresCard(
                        criteres: _criteres,
                        onCritereChanged: (name, value) {
                          setState(() => _criteres[name] = value);
                          _updateNote();
                        },
                      ),
                      const SizedBox(height: 16),

                      // Commentaire
                      EvaluationCommentaireCard(
                          controller: _commentaireController),
                      const SizedBox(height: 28),

                      // Bouton soumettre
                      EvaluationSubmitButton(
                        isLoading: _isLoading,
                        onTap: _soumettre,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
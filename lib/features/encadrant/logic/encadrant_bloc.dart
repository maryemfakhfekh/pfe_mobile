// lib/features/encadrant/logic/encadrant_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/evaluation_model.dart';
import '../data/models/stagiaire_encadrant_model.dart';
import '../data/models/tache_encadrant_model.dart';
import '../repositories/encadrant_repository.dart';
import 'encadrant_event.dart';
import 'encadrant_state.dart';

class EncadrantBloc extends Bloc<EncadrantEvent, EncadrantState> {
	final EncadrantRepository repository;

	EncadrantBloc({required this.repository})
			: super(const EncadrantState()) {
		on<EncadrantDashboardRequested>(_onDashboardRequested);
		on<EncadrantStagiairesRequested>(_onStagiairesRequested);
		on<EncadrantTachesRequested>(_onTachesRequested);
		on<EncadrantTacheCreated>(_onTacheCreated);
		on<EncadrantTacheUpdated>(_onTacheUpdated);
		on<EncadrantTacheDeleted>(_onTacheDeleted);
		on<EncadrantCommentaireTacheAdded>(_onCommentaireTacheAdded);
		on<EncadrantEvaluationSubmitted>(_onEvaluationSubmitted);
	}

	Map<int, List<TacheEncadrantModel>> _withTaches({
		required int stagiaireId,
		required List<TacheEncadrantModel> taches,
	}) {
		final updated = Map<int, List<TacheEncadrantModel>>.from(
				state.tachesByStagiaire);
		updated[stagiaireId] = taches;
		return updated;
	}

	// ── Recalcule tachesTotales et tachesTerminees
	// depuis les tâches réelles chargées du backend
	List<StagiaireEncadrantModel> _enrichStagiaires(
			List<StagiaireEncadrantModel> stagiaires,
			Map<int, List<TacheEncadrantModel>> tachesMap,
			) {
		return stagiaires.map((s) {
			final taches = tachesMap[s.id] ?? [];
			final total = taches.length;
			final termine = taches
					.where((t) => t.statut == StatutTacheEncadrant.termine)
					.length;
			return StagiaireEncadrantModel(
				id: s.id,
				utilisateurId: s.utilisateurId,
				nomComplet: s.nomComplet,
				email: s.email,
				sujetTitre: s.sujetTitre,
				filiere: s.filiere,
				dateDebut: s.dateDebut,
				dateFin: s.dateFin,
				tachesTerminees: termine,
				tachesTotales: total,
				rapportDepose: s.rapportDepose,
				progressionGlobale: total > 0 ? termine / total : 0.0,
			);
		}).toList();
	}

	Future<void> _onDashboardRequested(
			EncadrantDashboardRequested event,
			Emitter<EncadrantState> emit,
			) async {
		emit(state.copyWith(isLoading: true, clearError: true, clearSuccess: true));
		try {
			final dashboard = await repository.getDashboard();
			emit(state.copyWith(isLoading: false, dashboard: dashboard));
		} catch (e) {
			emit(state.copyWith(isLoading: false, error: e.toString()));
		}
	}

	Future<void> _onStagiairesRequested(
			EncadrantStagiairesRequested event,
			Emitter<EncadrantState> emit,
			) async {
		emit(state.copyWith(isLoading: true, clearError: true, clearSuccess: true));
		try {
			// 1. Charge les stagiaires
			final stagiaires = await repository.getMesStagiaires();

			// 2. Charge les tâches de chaque stagiaire en parallèle
			final tachesMap = <int, List<TacheEncadrantModel>>{};
			await Future.wait(stagiaires.map((s) async {
				try {
					final taches = await repository.getTachesByStagiaire(s.id);
					tachesMap[s.id] = taches;
				} catch (_) {
					tachesMap[s.id] = [];
				}
			}));

			// 3. Enrichit les stagiaires avec les vraies stats
			final enriched = _enrichStagiaires(stagiaires, tachesMap);

			emit(state.copyWith(
				isLoading: false,
				stagiaires: enriched,
				tachesByStagiaire: tachesMap,
			));
		} catch (e) {
			emit(state.copyWith(isLoading: false, error: e.toString()));
		}
	}

	Future<void> _onTachesRequested(
			EncadrantTachesRequested event,
			Emitter<EncadrantState> emit,
			) async {
		emit(state.copyWith(isLoading: true, clearError: true, clearSuccess: true));
		try {
			final taches = await repository.getTachesByStagiaire(event.stagiaireId);
			final newTachesMap = _withTaches(
					stagiaireId: event.stagiaireId, taches: taches);

			// Recalcule aussi les stats du stagiaire concerné
			final enriched = _enrichStagiaires(state.stagiaires, newTachesMap);

			emit(state.copyWith(
				isLoading: false,
				tachesByStagiaire: newTachesMap,
				stagiaires: enriched,
			));
		} catch (e) {
			emit(state.copyWith(isLoading: false, error: e.toString()));
		}
	}

	Future<void> _onTacheCreated(
			EncadrantTacheCreated event,
			Emitter<EncadrantState> emit,
			) async {
		emit(state.copyWith(isLoading: true, clearError: true, clearSuccess: true));
		try {
			await repository.createTache(
				stagiaireId:  event.stagiaireId,
				titre:        event.titre,
				description:  event.description,
				dateEcheance: event.dateEcheance,
				statut:       event.statut,
				priorite:     event.priorite,
			);
			final taches = await repository.getTachesByStagiaire(event.stagiaireId);
			final newTachesMap = _withTaches(
					stagiaireId: event.stagiaireId, taches: taches);
			final enriched = _enrichStagiaires(state.stagiaires, newTachesMap);

			emit(state.copyWith(
				isLoading: false,
				tachesByStagiaire: newTachesMap,
				stagiaires: enriched,
				successMessage: 'Tâche créée avec succès',
			));
		} catch (e) {
			emit(state.copyWith(isLoading: false, error: e.toString()));
		}
	}

	Future<void> _onTacheUpdated(
			EncadrantTacheUpdated event,
			Emitter<EncadrantState> emit,
			) async {
		emit(state.copyWith(isLoading: true, clearError: true, clearSuccess: true));
		try {
			await repository.updateTache(event.tache);
			final taches = await repository
					.getTachesByStagiaire(event.tache.stagiaireId);
			final newTachesMap = _withTaches(
					stagiaireId: event.tache.stagiaireId, taches: taches);
			final enriched = _enrichStagiaires(state.stagiaires, newTachesMap);

			emit(state.copyWith(
				isLoading: false,
				tachesByStagiaire: newTachesMap,
				stagiaires: enriched,
				successMessage: 'Tâche mise à jour',
			));
		} catch (e) {
			emit(state.copyWith(isLoading: false, error: e.toString()));
		}
	}

	Future<void> _onTacheDeleted(
			EncadrantTacheDeleted event,
			Emitter<EncadrantState> emit,
			) async {
		emit(state.copyWith(isLoading: true, clearError: true, clearSuccess: true));
		try {
			await repository.deleteTache(
					stagiaireId: event.stagiaireId, tacheId: event.tacheId);
			final taches = await repository.getTachesByStagiaire(event.stagiaireId);
			final newTachesMap = _withTaches(
					stagiaireId: event.stagiaireId, taches: taches);
			final enriched = _enrichStagiaires(state.stagiaires, newTachesMap);

			emit(state.copyWith(
				isLoading: false,
				tachesByStagiaire: newTachesMap,
				stagiaires: enriched,
				successMessage: 'Tâche supprimée',
			));
		} catch (e) {
			emit(state.copyWith(isLoading: false, error: e.toString()));
		}
	}

	Future<void> _onCommentaireTacheAdded(
			EncadrantCommentaireTacheAdded event,
			Emitter<EncadrantState> emit,
			) async {
		emit(state.copyWith(isLoading: true, clearError: true, clearSuccess: true));
		try {
			await repository.addCommentaireTache(
				stagiaireId: event.stagiaireId,
				tacheId:     event.tacheId,
				commentaire: event.commentaire,
			);
			final taches = await repository.getTachesByStagiaire(event.stagiaireId);
			final newTachesMap = _withTaches(
					stagiaireId: event.stagiaireId, taches: taches);
			final enriched = _enrichStagiaires(state.stagiaires, newTachesMap);

			emit(state.copyWith(
				isLoading: false,
				tachesByStagiaire: newTachesMap,
				stagiaires: enriched,
				successMessage: 'Commentaire ajouté',
			));
		} catch (e) {
			emit(state.copyWith(isLoading: false, error: e.toString()));
		}
	}

	Future<void> _onEvaluationSubmitted(
			EncadrantEvaluationSubmitted event,
			Emitter<EncadrantState> emit,
			) async {
		emit(state.copyWith(isLoading: true, clearError: true, clearSuccess: true));
		try {
			final evaluation = await repository.submitEvaluation(
				stagiaireId: event.stagiaireId,
				note:        event.note,
				commentaire: event.commentaire,
			);
			final updatedEvaluations =
			Map<int, EvaluationModel>.from(state.evaluationsByStagiaire)
				..[event.stagiaireId] = evaluation;
			emit(state.copyWith(
				isLoading: false,
				evaluationsByStagiaire: updatedEvaluations,
				successMessage: 'Évaluation soumise au RH',
			));
		} catch (e) {
			emit(state.copyWith(isLoading: false, error: e.toString()));
		}
	}
}
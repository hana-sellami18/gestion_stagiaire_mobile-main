import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/evaluation_model.dart';
import '../data/models/tache_encadrant_model.dart';
import '../repositories/encadrant_repository.dart';
import 'encadrant_event.dart';
import 'encadrant_state.dart';

class EncadrantBloc extends Bloc<EncadrantEvent, EncadrantState> {
  final EncadrantRepository repository;

  EncadrantBloc({required this.repository}) : super(const EncadrantState()) {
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
	  state.tachesByStagiaire,
	);
	updated[stagiaireId] = taches;
	return updated;
  }

  Future<void> _onDashboardRequested(
	EncadrantDashboardRequested event,
	Emitter<EncadrantState> emit,
  ) async {
	emit(state.copyWith(isLoading: true, clearError: true, clearSuccess: true));
	try {
	  final dashboard = await repository.getDashboard();
	  emit(state.copyWith(
		isLoading: false,
		dashboard: dashboard,
	  ));
	} catch (e) {
	  emit(state.copyWith(
		isLoading: false,
		error: e.toString(),
	  ));
	}
  }

  Future<void> _onStagiairesRequested(
	EncadrantStagiairesRequested event,
	Emitter<EncadrantState> emit,
  ) async {
	emit(state.copyWith(isLoading: true, clearError: true, clearSuccess: true));
	try {
	  final stagiaires = await repository.getMesStagiaires();
	  emit(state.copyWith(
		isLoading: false,
		stagiaires: stagiaires,
	  ));
	} catch (e) {
	  emit(state.copyWith(
		isLoading: false,
		error: e.toString(),
	  ));
	}
  }

  Future<void> _onTachesRequested(
	EncadrantTachesRequested event,
	Emitter<EncadrantState> emit,
  ) async {
	emit(state.copyWith(isLoading: true, clearError: true, clearSuccess: true));
	try {
	  final taches = await repository.getTachesByStagiaire(event.stagiaireId);
	  emit(state.copyWith(
		isLoading: false,
		tachesByStagiaire: _withTaches(
		  stagiaireId: event.stagiaireId,
		  taches: taches,
		),
	  ));
	} catch (e) {
	  emit(state.copyWith(
		isLoading: false,
		error: e.toString(),
	  ));
	}
  }

  Future<void> _onTacheCreated(
	EncadrantTacheCreated event,
	Emitter<EncadrantState> emit,
  ) async {
	emit(state.copyWith(isLoading: true, clearError: true, clearSuccess: true));
	try {
	  await repository.createTache(
		stagiaireId: event.stagiaireId,
		titre: event.titre,
		description: event.description,
		dateEcheance: event.dateEcheance,
		statut: event.statut,
	  );

	  final taches = await repository.getTachesByStagiaire(event.stagiaireId);
	  emit(state.copyWith(
		isLoading: false,
		tachesByStagiaire: _withTaches(
		  stagiaireId: event.stagiaireId,
		  taches: taches,
		),
		successMessage: 'Tache creee avec succes',
	  ));
	} catch (e) {
	  emit(state.copyWith(
		isLoading: false,
		error: e.toString(),
	  ));
	}
  }

  Future<void> _onTacheUpdated(
	EncadrantTacheUpdated event,
	Emitter<EncadrantState> emit,
  ) async {
	emit(state.copyWith(isLoading: true, clearError: true, clearSuccess: true));
	try {
	  await repository.updateTache(event.tache);
	  final taches = await repository.getTachesByStagiaire(event.tache.stagiaireId);

	  emit(state.copyWith(
		isLoading: false,
		tachesByStagiaire: _withTaches(
		  stagiaireId: event.tache.stagiaireId,
		  taches: taches,
		),
		successMessage: 'Tache mise a jour',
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
		stagiaireId: event.stagiaireId,
		tacheId: event.tacheId,
	  );
	  final taches = await repository.getTachesByStagiaire(event.stagiaireId);

	  emit(state.copyWith(
		isLoading: false,
		tachesByStagiaire: _withTaches(
		  stagiaireId: event.stagiaireId,
		  taches: taches,
		),
		successMessage: 'Tache supprimee',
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
		tacheId: event.tacheId,
		commentaire: event.commentaire,
	  );
	  final taches = await repository.getTachesByStagiaire(event.stagiaireId);

	  emit(state.copyWith(
		isLoading: false,
		tachesByStagiaire: _withTaches(
		  stagiaireId: event.stagiaireId,
		  taches: taches,
		),
		successMessage: 'Commentaire ajoute',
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
		note: event.note,
		commentaire: event.commentaire,
	  );
	  final updatedEvaluations = Map<int, EvaluationModel>.from(
		state.evaluationsByStagiaire,
	  )..[event.stagiaireId] = evaluation;

	  emit(state.copyWith(
		isLoading: false,
		evaluationsByStagiaire: updatedEvaluations,
		successMessage: 'Evaluation soumise au RH',
	  ));
	} catch (e) {
	  emit(state.copyWith(isLoading: false, error: e.toString()));
	}
  }
}


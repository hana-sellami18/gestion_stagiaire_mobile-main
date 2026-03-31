import '../data/models/dashboard_encadrant_model.dart';
import '../data/models/evaluation_model.dart';
import '../data/models/stagiaire_encadrant_model.dart';
import '../data/models/tache_encadrant_model.dart';

class EncadrantState {
  final bool isLoading;
  final String? error;
  final String? successMessage;
  final DashboardEncadrantModel? dashboard;
  final List<StagiaireEncadrantModel> stagiaires;
  final Map<int, List<TacheEncadrantModel>> tachesByStagiaire;
  final Map<int, EvaluationModel> evaluationsByStagiaire;

  const EncadrantState({
	this.isLoading = false,
	this.error,
	this.successMessage,
	this.dashboard,
	this.stagiaires = const [],
	this.tachesByStagiaire = const {},
	this.evaluationsByStagiaire = const {},
  });

  EncadrantState copyWith({
	bool? isLoading,
	String? error,
	bool clearError = false,
	String? successMessage,
	bool clearSuccess = false,
	DashboardEncadrantModel? dashboard,
	List<StagiaireEncadrantModel>? stagiaires,
	Map<int, List<TacheEncadrantModel>>? tachesByStagiaire,
	Map<int, EvaluationModel>? evaluationsByStagiaire,
  }) {
	return EncadrantState(
	  isLoading: isLoading ?? this.isLoading,
	  error: clearError ? null : (error ?? this.error),
	  successMessage:
		  clearSuccess ? null : (successMessage ?? this.successMessage),
	  dashboard: dashboard ?? this.dashboard,
	  stagiaires: stagiaires ?? this.stagiaires,
	  tachesByStagiaire: tachesByStagiaire ?? this.tachesByStagiaire,
	  evaluationsByStagiaire:
		  evaluationsByStagiaire ?? this.evaluationsByStagiaire,
	);
  }
}


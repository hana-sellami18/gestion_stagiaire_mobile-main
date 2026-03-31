import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../core/api/api_endpoints.dart';
import '../../../core/api/dio_client.dart';
import '../data/models/dashboard_encadrant_model.dart';
import '../data/models/encadrant_profile_model.dart';
import '../data/models/evaluation_model.dart';
import '../data/models/stagiaire_encadrant_model.dart';
import '../data/models/tache_encadrant_model.dart';

class EncadrantRepository {
  final DioClient _apiClient;
  final FlutterSecureStorage _storage;

  int _nextTacheId = 1000;
  int _nextEvaluationId = 500;

  final List<StagiaireEncadrantModel> _mockStagiaires = [
	StagiaireEncadrantModel(
	  id: 1,
	  nomComplet: 'Ahmed Ben Ali',
	  email: 'ahmed@gmail.com',
	  sujetTitre: 'Stage IA - Analyse CV',
	  filiere: 'Informatique',
	  dateDebut: '01/03/2025',
	  dateFin: '30/06/2025',
	  progressionGlobale: 0.6,
	  tachesTerminees: 6,
	  tachesTotales: 10,
	  rapportDepose: false,
	),
	StagiaireEncadrantModel(
	  id: 2,
	  nomComplet: 'Sana Trabelsi',
	  email: 'sana@gmail.com',
	  sujetTitre: 'Stage Fullstack Angular',
	  filiere: 'Genie Logiciel',
	  dateDebut: '15/03/2025',
	  dateFin: '15/07/2025',
	  progressionGlobale: 0.3,
	  tachesTerminees: 3,
	  tachesTotales: 10,
	  rapportDepose: false,
	),
	StagiaireEncadrantModel(
	  id: 3,
	  nomComplet: 'Youssef Gharbi',
	  email: 'youssef@gmail.com',
	  sujetTitre: 'Stage Mobile Flutter',
	  filiere: 'Multimedia',
	  dateDebut: '01/02/2025',
	  dateFin: '31/05/2025',
	  progressionGlobale: 0.8,
	  tachesTerminees: 8,
	  tachesTotales: 10,
	  rapportDepose: true,
	),
  ];

  final Map<int, List<TacheEncadrantModel>> _mockTachesByStagiaire = {
	1: [
	  TacheEncadrantModel(
		id: 11,
		stagiaireId: 1,
		titre: 'Implementer le login',
		description: 'Ecran + validation + appel API',
		dateEcheance: DateTime(2026, 4, 5),
		statut: StatutTacheEncadrant.termine,
	  ),
	  TacheEncadrantModel(
		id: 12,
		stagiaireId: 1,
		titre: 'Creer les APIs REST',
		description: 'Endpoints auth et sujets',
		dateEcheance: DateTime(2026, 4, 10),
		statut: StatutTacheEncadrant.enCours,
	  ),
	],
	2: [
	  TacheEncadrantModel(
		id: 21,
		stagiaireId: 2,
		titre: 'Design UI Flutter',
		description: 'Composants reutilisables + theme',
		dateEcheance: DateTime(2026, 4, 8),
		statut: StatutTacheEncadrant.aFaire,
	  ),
	],
  };

  EncadrantRepository(this._apiClient)
	  : _storage = const FlutterSecureStorage();

  Future<Map<String, String>> _headers() async {
	final token = await _storage.read(key: 'token') ?? '';
	if (token.isEmpty) return {};
	return {'Authorization': 'Bearer $token'};
  }

  Future<DashboardEncadrantModel> getDashboard() async {
	try {
	  final response = await _apiClient.dio.get(
		ApiEndpoints.encadrantDashboard,
		options: Options(headers: await _headers()),
	  );
	  return DashboardEncadrantModel.fromJson(response.data);
	} catch (_) {
	  final taches = _mockTachesByStagiaire.values.expand((v) => v).toList();
	  final enAttente = taches
		  .where((t) => t.statut != StatutTacheEncadrant.termine)
		  .length;
	  return DashboardEncadrantModel(
		stagiairesCount: _mockStagiaires.length,
		tachesCreees: taches.length,
		tachesEnAttente: enAttente,
		notificationsEnAttente: enAttente,
	  );
	}
  }

  Future<List<StagiaireEncadrantModel>> getMesStagiaires() async {
	try {
	  final response = await _apiClient.dio.get(
		ApiEndpoints.encadrantStagiaires,
		options: Options(headers: await _headers()),
	  );
	  final list = response.data as List;
	  return list.map((item) => StagiaireEncadrantModel.fromJson(item)).toList();
	} catch (_) {
	  return _mockStagiaires;
	}
  }

  Future<List<TacheEncadrantModel>> getTachesByStagiaire(int stagiaireId) async {
	try {
	  final response = await _apiClient.dio.get(
		ApiEndpoints.encadrantTachesByStagiaire(stagiaireId),
		options: Options(headers: await _headers()),
	  );
	  final list = response.data as List;
	  return list.map((item) => TacheEncadrantModel.fromJson(item)).toList();
	} catch (_) {
	  return List<TacheEncadrantModel>.from(
		_mockTachesByStagiaire[stagiaireId] ?? const [],
	  );
	}
  }

  Future<TacheEncadrantModel> createTache({
	required int stagiaireId,
	required String titre,
	required String description,
	required DateTime dateEcheance,
	required StatutTacheEncadrant statut,
  }) async {
	final payload = {
	  'stagiaireId': stagiaireId,
	  'titre': titre,
	  'description': description,
	  'dateEcheance': dateEcheance.toIso8601String(),
	  'statut': statut.apiValue,
	};

	try {
	  final response = await _apiClient.dio.post(
		ApiEndpoints.encadrantTaches,
		options: Options(headers: await _headers()),
		data: payload,
	  );
	  return TacheEncadrantModel.fromJson(response.data);
	} catch (_) {
	  final created = TacheEncadrantModel(
		id: _nextTacheId++,
		stagiaireId: stagiaireId,
		titre: titre,
		description: description,
		dateEcheance: dateEcheance,
		statut: statut,
	  );
	  final list = _mockTachesByStagiaire[stagiaireId] ?? <TacheEncadrantModel>[];
	  list.insert(0, created);
	  _mockTachesByStagiaire[stagiaireId] = list;
	  return created;
	}
  }

  Future<TacheEncadrantModel> updateTache(TacheEncadrantModel tache) async {
	try {
	  final response = await _apiClient.dio.put(
		ApiEndpoints.encadrantTacheById(tache.id),
		options: Options(headers: await _headers()),
		data: tache.toJson(),
	  );
	  return TacheEncadrantModel.fromJson(response.data);
	} catch (_) {
	  final list = _mockTachesByStagiaire[tache.stagiaireId] ?? <TacheEncadrantModel>[];
	  final index = list.indexWhere((e) => e.id == tache.id);
	  if (index >= 0) {
		list[index] = tache;
	  }
	  _mockTachesByStagiaire[tache.stagiaireId] = list;
	  return tache;
	}
  }

  Future<void> deleteTache({
	required int stagiaireId,
	required int tacheId,
  }) async {
	try {
	  await _apiClient.dio.delete(
		ApiEndpoints.encadrantTacheById(tacheId),
		options: Options(headers: await _headers()),
	  );
	} catch (_) {
	  final list = _mockTachesByStagiaire[stagiaireId] ?? <TacheEncadrantModel>[];
	  list.removeWhere((e) => e.id == tacheId);
	  _mockTachesByStagiaire[stagiaireId] = list;
	}
  }

  Future<TacheEncadrantModel?> addCommentaireTache({
	required int stagiaireId,
	required int tacheId,
	required String commentaire,
  }) async {
	final payload = {'commentaire': commentaire};
	try {
	  final response = await _apiClient.dio.post(
		ApiEndpoints.encadrantTacheCommentaires(tacheId),
		options: Options(headers: await _headers()),
		data: payload,
	  );
	  return TacheEncadrantModel.fromJson(response.data);
	} catch (_) {
	  final list = _mockTachesByStagiaire[stagiaireId] ?? <TacheEncadrantModel>[];
	  final index = list.indexWhere((e) => e.id == tacheId);
	  if (index < 0) return null;

	  final updatedComments = List<String>.from(list[index].commentaires)
		..add(commentaire);
	  final updated = list[index].copyWith(commentaires: updatedComments);
	  list[index] = updated;
	  _mockTachesByStagiaire[stagiaireId] = list;
	  return updated;
	}
  }

  Future<EvaluationModel> submitEvaluation({
	required int stagiaireId,
	required double note,
	required String commentaire,
  }) async {
	final payload = {
	  'stagiaireId': stagiaireId,
	  'noteFinale': note,
	  'commentaire': commentaire,
	};

	try {
	  final response = await _apiClient.dio.post(
		ApiEndpoints.encadrantEvaluations,
		options: Options(headers: await _headers()),
		data: payload,
	  );
	  return EvaluationModel.fromJson(response.data);
	} catch (_) {
	  return EvaluationModel(
		id: _nextEvaluationId++,
		stagiaireId: stagiaireId,
		noteFinale: note,
		commentaire: commentaire,
		statut: 'SOUMIS_A_RH',
		submittedAt: DateTime.now(),
	  );
	}
  }

  // ── Récupérer le profil de l'encadrant ──────────────────
  Future<EncadrantProfileModel> getProfile() async {
	try {
	  final response = await _apiClient.dio.get(
		'/encadrants/profile',
		options: Options(headers: await _headers()),
	  );
	  return EncadrantProfileModel.fromJson(response.data);
	} catch (_) {
	  // Mock data
	  final nomComplet = await _storage.read(key: 'nomComplet') ?? 'Encadrant';
	  final email = await _storage.read(key: 'email') ?? 'encadrant@example.com';
	  final telephone = await _storage.read(key: 'telephone') ?? '0123456789';
	  final dateNaissance = await _storage.read(key: 'dateNaissance') ?? '01/01/1990';
	  
	  return EncadrantProfileModel(
		id: 1,
		nomComplet: nomComplet,
		email: email,
		telephone: telephone,
		dateNaissance: dateNaissance,
		stagairesCount: _mockStagiaires.length,
		dateCreation: DateTime.now(),
	  );
	}
  }
}

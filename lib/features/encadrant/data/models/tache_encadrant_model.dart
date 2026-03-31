enum StatutTacheEncadrant {
  aFaire,
  enCours,
  termine,
}

extension StatutTacheEncadrantX on StatutTacheEncadrant {
  String get apiValue {
	switch (this) {
	  case StatutTacheEncadrant.aFaire:
		return 'A_FAIRE';
	  case StatutTacheEncadrant.enCours:
		return 'EN_COURS';
	  case StatutTacheEncadrant.termine:
		return 'TERMINE';
	}
  }

  String get uiLabel {
	switch (this) {
	  case StatutTacheEncadrant.aFaire:
		return 'A faire';
	  case StatutTacheEncadrant.enCours:
		return 'En cours';
	  case StatutTacheEncadrant.termine:
		return 'Termine';
	}
  }

  static StatutTacheEncadrant fromApiValue(String? raw) {
	switch ((raw ?? '').toUpperCase()) {
	  case 'EN_COURS':
		return StatutTacheEncadrant.enCours;
	  case 'TERMINE':
		return StatutTacheEncadrant.termine;
	  case 'A_FAIRE':
	  default:
		return StatutTacheEncadrant.aFaire;
	}
  }
}

class TacheEncadrantModel {
  final int id;
  final int stagiaireId;
  final String titre;
  final String description;
  final DateTime? dateEcheance;
  final StatutTacheEncadrant statut;
  final List<String> commentaires;

  const TacheEncadrantModel({
	required this.id,
	required this.stagiaireId,
	required this.titre,
	required this.description,
	required this.dateEcheance,
	required this.statut,
	this.commentaires = const [],
  });

  factory TacheEncadrantModel.fromJson(Map<String, dynamic> json) {
	return TacheEncadrantModel(
	  id: json['id'] ?? 0,
	  stagiaireId: json['stagiaireId'] ?? 0,
	  titre: json['titre'] ?? '',
	  description: json['description'] ?? '',
	  dateEcheance: json['dateEcheance'] != null
		  ? DateTime.tryParse(json['dateEcheance'].toString())
		  : null,
	  statut: StatutTacheEncadrantX.fromApiValue(json['statut']?.toString()),
	  commentaires: (json['commentaires'] as List?)
			  ?.map((item) => item.toString())
			  .toList() ??
		  const [],
	);
  }

  Map<String, dynamic> toJson() {
	return {
	  'id': id,
	  'stagiaireId': stagiaireId,
	  'titre': titre,
	  'description': description,
	  'dateEcheance': dateEcheance?.toIso8601String(),
	  'statut': statut.apiValue,
	  'commentaires': commentaires,
	};
  }

  TacheEncadrantModel copyWith({
	int? id,
	int? stagiaireId,
	String? titre,
	String? description,
	DateTime? dateEcheance,
	StatutTacheEncadrant? statut,
	List<String>? commentaires,
  }) {
	return TacheEncadrantModel(
	  id: id ?? this.id,
	  stagiaireId: stagiaireId ?? this.stagiaireId,
	  titre: titre ?? this.titre,
	  description: description ?? this.description,
	  dateEcheance: dateEcheance ?? this.dateEcheance,
	  statut: statut ?? this.statut,
	  commentaires: commentaires ?? this.commentaires,
	);
  }
}


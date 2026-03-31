class StagiaireEncadrantModel {
  final int id;
  final String nomComplet;
  final String email;
  final String sujetTitre;
  final String filiere;
  final String dateDebut;
  final String dateFin;
  final double progressionGlobale;
  final int tachesTerminees;
  final int tachesTotales;
  final bool rapportDepose;

  StagiaireEncadrantModel({
    required this.id,
    required this.nomComplet,
    required this.email,
    required this.sujetTitre,
    required this.filiere,
    required this.dateDebut,
    required this.dateFin,
    required this.progressionGlobale,
    required this.tachesTerminees,
    required this.tachesTotales,
    required this.rapportDepose,
  });

  factory StagiaireEncadrantModel.fromJson(Map<String, dynamic> json) {
    return StagiaireEncadrantModel(
      id: json['id'] ?? 0,
      nomComplet: json['nomComplet'] ?? '',
      email: json['email'] ?? '',
      sujetTitre: json['sujetTitre'] ?? '',
      filiere: json['filiere'] ?? '',
      dateDebut: json['dateDebut'] ?? '',
      dateFin: json['dateFin'] ?? '',
      progressionGlobale: (json['progressionGlobale'] ?? 0).toDouble(),
      tachesTerminees: json['tachesTerminees'] ?? 0,
      tachesTotales: json['tachesTotales'] ?? 0,
      rapportDepose: json['rapportDepose'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nomComplet': nomComplet,
      'email': email,
      'sujetTitre': sujetTitre,
      'filiere': filiere,
      'dateDebut': dateDebut,
      'dateFin': dateFin,
      'progressionGlobale': progressionGlobale,
      'tachesTerminees': tachesTerminees,
      'tachesTotales': tachesTotales,
      'rapportDepose': rapportDepose,
    };
  }
}
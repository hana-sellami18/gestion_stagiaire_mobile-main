class EvaluationModel {
  final int id;
  final int stagiaireId;
  final double noteFinale;
  final String commentaire;
  final String statut;
  final DateTime? submittedAt;

  const EvaluationModel({
	required this.id,
	required this.stagiaireId,
	required this.noteFinale,
	required this.commentaire,
	required this.statut,
	this.submittedAt,
  });

  factory EvaluationModel.fromJson(Map<String, dynamic> json) {
	return EvaluationModel(
	  id: json['id'] ?? 0,
	  stagiaireId: json['stagiaireId'] ?? 0,
	  noteFinale: (json['noteFinale'] ?? 0).toDouble(),
	  commentaire: json['commentaire'] ?? '',
	  statut: json['statut']?.toString() ?? 'BROUILLON',
	  submittedAt: json['submittedAt'] != null
		  ? DateTime.tryParse(json['submittedAt'].toString())
		  : null,
	);
  }

  Map<String, dynamic> toJson() {
	return {
	  'id': id,
	  'stagiaireId': stagiaireId,
	  'noteFinale': noteFinale,
	  'commentaire': commentaire,
	  'statut': statut,
	  'submittedAt': submittedAt?.toIso8601String(),
	};
  }
}


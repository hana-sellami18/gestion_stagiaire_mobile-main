class ApiEndpoints {
  // Base
  static const String baseUrl = "http://10.0.2.2:8089/api";

  // Auth
  static const String login = "/auth/login";
  static const String register = "/auth/register";

  // Références (Listes dynamiques)
  static const String filieres = "/references/filieres";
  static const String cycles = "/references/cycles";

  // Sujets
  // Dans ApiEndpoints
  static const String subjects = "/sujets";
  static const String subjectsDisponibles = "/sujets/disponibles"; // ✅ Ajoutez bien /disponibles icijouté
  static const String addSubject = "/sujets/add";

  // Stagiaires
  static const String interns = "/stagiaires";
  static const String internProfile = "/stagiaires/profile";
  static const String postuler = "/candidatures/postuler";

  // Encadrant
  static const String encadrantDashboard = "/encadrants/dashboard";
  static const String encadrantStagiaires = "/encadrants/stagiaires";
  static const String encadrantTaches = "/encadrants/taches";
  static const String encadrantEvaluations = "/encadrants/evaluations";

  static String encadrantTachesByStagiaire(int stagiaireId) {
    return "/encadrants/stagiaires/$stagiaireId/taches";
  }

  static String encadrantTacheById(int tacheId) {
    return "/encadrants/taches/$tacheId";
  }

  static String encadrantTacheCommentaires(int tacheId) {
    return "/encadrants/taches/$tacheId/commentaires";
  }


}
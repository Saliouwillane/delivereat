class ApiException implements Exception {
  final int statusCode;
  final String code;
  final String message;

  ApiException({
    required this.statusCode,
    required this.code,
    required this.message,
  });

  factory ApiException.fromResponseData(int statusCode, dynamic data) {
    try {
      final error = data['error'];
      return ApiException(
        statusCode: statusCode,
        code: error['code'] ?? 'UNKNOWN',
        message: error['message'] ?? 'Une erreur est survenue',
      );
    } catch (_) {
      return ApiException(
        statusCode: statusCode,
        code: 'UNKNOWN',
        message: 'Une erreur est survenue',
      );
    }
  }

  factory ApiException.network() => ApiException(
    statusCode: 0,
    code: 'NETWORK_ERROR',
    message: 'Pas de connexion internet',
  );

  /// Message convivial, utilisé pour Partie 5 (gestion globale des erreurs)
  String get friendlyMessage {
    switch (code) {
      case 'EMAIL_TAKEN':
        return 'Cette adresse e-mail est déjà utilisée';
      case 'INVALID_CREDENTIALS':
        return 'Identifiants incorrects';
      case 'ALREADY_REVIEWED':
        return 'Vous avez déjà noté ce restaurant';
      case 'RESTAURANT_CLOSED':
        return 'Ce restaurant est actuellement fermé';
      case 'MIXED_RESTAURANTS':
        return 'Votre panier contient un autre restaurant';
      case 'CANNOT_CANCEL':
        return 'Cette commande ne peut plus être annulée';
      case 'FILE_TOO_LARGE':
        return 'Le fichier dépasse la taille maximale (2 Mo)';
      case 'RATE_LIMITED':
        return 'Trop de requêtes, réessayez dans un instant';
      case 'NETWORK_ERROR':
        return 'Pas de connexion internet';
      case 'VALIDATION_ERROR':
        return message; // message précis renvoyé par l'API
      default:
        return message.isNotEmpty ? message : 'Une erreur est survenue';
    }
  }
}

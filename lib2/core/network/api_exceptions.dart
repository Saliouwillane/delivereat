/// Représente une erreur métier renvoyée par l'API, au format uniforme
/// {"error": {"code": ..., "message": ...}}
class ApiException implements Exception {
  final int statusCode;
  final String code;
  final String message;

  ApiException({
    required this.statusCode,
    required this.code,
    required this.message,
  });

  factory ApiException.fromResponse(
    int statusCode,
    Map<String, dynamic>? data,
  ) {
    final error = data?['error'] as Map<String, dynamic>?;
    return ApiException(
      statusCode: statusCode,
      code: error?['code']?.toString() ?? 'UNKNOWN_ERROR',
      message: error?['message']?.toString() ?? 'Une erreur est survenue.',
    );
  }

  factory ApiException.network() => ApiException(
    statusCode: 0,
    code: 'NETWORK_ERROR',
    message: 'Pas de connexion internet. Vérifiez votre réseau.',
  );

  factory ApiException.timeout() => ApiException(
    statusCode: 0,
    code: 'TIMEOUT',
    message: 'Le serveur met trop de temps à répondre.',
  );

  factory ApiException.unknown([String? detail]) => ApiException(
    statusCode: 0,
    code: 'UNKNOWN_ERROR',
    message: detail ?? 'Une erreur inattendue est survenue.',
  );

  /// Traduit le code d'erreur en message utilisateur clair (Partie 5).
  /// Chaque écran peut appeler ceci pour un affichage cohérent.
  String get userMessage {
    switch (statusCode) {
      case 429:
        return 'Trop de requêtes, réessayez dans un instant.';
    }
    switch (code) {
      case 'TOKEN_EXPIRED':
        return 'Votre session a expiré, reconnexion en cours...';
      case 'ALREADY_REVIEWED':
        return 'Vous avez déjà laissé un avis pour ce restaurant.';
      case 'RESTAURANT_CLOSED':
        return 'Ce restaurant est actuellement fermé.';
      case 'CANNOT_CANCEL':
        return 'Cette commande ne peut plus être annulée.';
      case 'FILE_TOO_LARGE':
        return 'Image trop volumineuse (2 Mo maximum).';
      case 'NETWORK_ERROR':
      case 'TIMEOUT':
        return message;
      default:
        return message;
    }
  }

  @override
  String toString() => 'ApiException($statusCode, $code, $message)';
}

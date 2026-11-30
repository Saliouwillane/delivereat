/// Toutes les constantes liées à l'API sont centralisées ICI.
/// Si l'adresse change en cours d'épreuve, on ne modifie QUE cette ligne.
class ApiConstants {
  ApiConstants._();

  ///  Adresse de base de l'API — seul endroit à modifier si elle change
  static const String baseUrl = 'https://delivereat.89-167-122-158.sslip.io/';

  /// Adresse WebSocket dérivée automatiquement de baseUrl (https -> wss)
  static String get wsUrl => baseUrl
      .replaceFirst('https://', 'wss://')
      .replaceFirst('http://', 'ws://');

  //  Auth
  static const String register = '/api/auth/register';
  static const String login = '/api/auth/login';
  static const String refresh = '/api/auth/refresh';
  static const String logout = '/api/auth/logout';

  //  Restaurants / Catalogue
  static const String categories = '/api/categories';
  static const String restaurants = '/api/restaurants';
  static String restaurantById(String id) => '/api/restaurants/$id';
  static String restaurantMenu(String id) => '/api/restaurants/$id/menu';
  static String restaurantReviews(String id) => '/api/restaurants/$id/reviews';

  static const String restaurant = '/api/restaurants/:id';
  static const String menurestaurant = '/api/restaurants/:id/menu';
  static const String avis = '/api/restaurants/:id/reviews';

  //  Favoris
  static const String favorites = '/api/me/favorites';
  static String favoriteById(String restaurantId) =>
      '/api/favorites/$restaurantId';

  //  Commandes
  static const String orders = '/api/orders';
  static String orderById(String id) => '/api/orders/$id';
  static String cancelOrder(String id) => '/api/orders/$id/cancel';
  static String orderWebSocket(String token) => '$wsUrl/ws?token=$token';

  //  Profil
  static const String profile = '/api/profile';
  static const String profilePhoto = '/api/profile/photo';

  static const String profil = '/api/auth/me';
  static const String avatar = '/api/auth/me/avatar';

  /// Préfixe les chemins d'images relatifs (/uploads/...) renvoyés par l'API
  static String resolveImageUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    if (path.startsWith('http')) return path;
    return '$baseUrl$path';
  }
}

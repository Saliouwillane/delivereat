class AppConstants {
  AppConstants._();

  static const String appName = 'DeliverEat';

  // Clés de stockage sécurisé
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';

  // Pagination
  static const int defaultPageSize = 10;

  // Debounce recherche
  static const Duration searchDebounce = Duration(milliseconds: 400);

  // Upload 2 Mo
  static const int maxPhotoSizeBytes = 2 * 1024 * 1024;

  // WebSocket
  static const Duration wsReconnectDelay = Duration(seconds: 3);
  static const Duration pollingFallbackInterval = Duration(seconds: 10);
}

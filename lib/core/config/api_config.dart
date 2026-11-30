class ApiConfig {
  // Une seule ligne à changer si le prof communique une nouvelle adresse
  static const String baseUrl = 'https://delivereat.89-167-122-158.sslip.io';

  static const String apiPrefix = '$baseUrl/api';

  // wss:// dérivé automatiquement de baseUrl
  static String wsUrl(String token) {
    final wsBase = baseUrl
        .replaceFirst('https://', 'wss://')
        .replaceFirst('http://', 'ws://');
    return '$wsBase/ws?token=$token';
  }

  // Pour préfixer les chemins /uploads/... renvoyés par l'API
  static String resolveImage(String? path) {
    if (path == null || path.isEmpty) return '';
    if (path.startsWith('http')) return path;
    return '$baseUrl$path';
  }
}

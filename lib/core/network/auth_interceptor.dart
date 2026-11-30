import 'dart:async';
import 'package:dio/dio.dart';
import '../storage/secure_storage_service.dart';
import '../config/api_config.dart';

class AuthInterceptor extends Interceptor {
  final Dio
  dio; // Dio principal (avec cet intercepteur), pour rejouer la requête
  final SecureStorageService storage;
  final void Function() onSessionExpired;

  AuthInterceptor({
    required this.dio,
    required this.storage,
    required this.onSessionExpired,
  });

  // Dio "nu", sans intercepteur, réservé UNIQUEMENT à /auth/refresh
  static final Dio _refreshDio = Dio(BaseOptions(baseUrl: ApiConfig.apiPrefix));

  bool _isRefreshing = false;
  final List<Completer<void>> _pendingRequests = [];

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final isAuthRoute = options.path.startsWith('/auth/');
    if (!isAuthRoute) {
      final token = await storage.getAccessToken();
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final response = err.response;
    final isTokenExpired =
        response?.statusCode == 401 &&
        response?.data is Map &&
        response?.data['error']?['code'] == 'TOKEN_EXPIRED';

    if (!isTokenExpired) {
      return handler.next(err);
    }

    // Un refresh est déjà en cours : on attend qu'il se termine
    if (_isRefreshing) {
      final completer = Completer<void>();
      _pendingRequests.add(completer);
      await completer.future;
      try {
        final retried = await _retry(err.requestOptions);
        return handler.resolve(retried);
      } catch (_) {
        return handler.next(err);
      }
    }

    _isRefreshing = true;
    try {
      final refreshToken = await storage.getRefreshToken();
      if (refreshToken == null) throw Exception('Pas de refresh token');

      final refreshResponse = await _refreshDio.post(
        '/auth/refresh',
        data: {'refreshToken': refreshToken},
      );

      // Rotation : nouvelle paire enregistrée immédiatement
      await storage.saveTokens(
        accessToken: refreshResponse.data['accessToken'],
        refreshToken: refreshResponse.data['refreshToken'],
      );

      _isRefreshing = false;
      for (final c in _pendingRequests) {
        c.complete();
      }
      _pendingRequests.clear();

      final retried = await _retry(err.requestOptions);
      return handler.resolve(retried);
    } catch (_) {
      _isRefreshing = false;
      for (final c in _pendingRequests) {
        c.complete();
      }
      _pendingRequests.clear();

      // Refresh token mort : session vraiment terminée
      await storage.clearTokens();
      onSessionExpired();
      return handler.next(err);
    }
  }

  Future<Response> _retry(RequestOptions requestOptions) async {
    final token = await storage.getAccessToken();
    final options = Options(
      method: requestOptions.method,
      headers: {...requestOptions.headers, 'Authorization': 'Bearer $token'},
    );
    return dio.request(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
    );
  }
}

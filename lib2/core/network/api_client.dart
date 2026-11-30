import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import 'api_exceptions.dart';

class ApiClient {
  late final Dio dio;

  ApiClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));

    // 🔜 Semaine 2 : ajout ici de l'intercepteur d'authentification
    // (Authorization header + refresh automatique sur 401/TOKEN_EXPIRED)
  }

  /// Convertit toute erreur Dio en ApiException exploitable par les écrans
  ApiException handleError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return ApiException.timeout();
    }
    if (e.type == DioExceptionType.connectionError) {
      return ApiException.network();
    }
    if (e.response != null) {
      return ApiException.fromResponse(
        e.response!.statusCode ?? 0,
        e.response!.data is Map<String, dynamic> ? e.response!.data : null,
      );
    }
    return ApiException.unknown(e.message);
  }
}

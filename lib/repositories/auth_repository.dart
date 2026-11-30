import 'package:dio/dio.dart';
import '../core/network/api_client.dart';
import '../core/storage/secure_storage_service.dart';
import '../models/user.dart';

class AuthRepository {
  final ApiClient apiClient;
  final SecureStorageService storage;

  AuthRepository({required this.apiClient, required this.storage});

  Future<AppUser> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await apiClient.dio.post(
        '/auth/register',
        data: {'name': name, 'email': email, 'password': password},
      );
      return _saveAndReturnUser(response);
    } on DioException catch (e) {
      throw apiClient.handleError(e);
    }
  }

  Future<AppUser> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await apiClient.dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );
      return _saveAndReturnUser(response);
    } on DioException catch (e) {
      throw apiClient.handleError(e);
    }
  }

  Future<AppUser> _saveAndReturnUser(Response response) async {
    final data = response.data;
    await storage.saveTokens(
      accessToken: data['accessToken'],
      refreshToken: data['refreshToken'],
    );
    return AppUser.fromJson(data['user']);
  }

  Future<AppUser> fetchMe() async {
    try {
      final response = await apiClient.dio.get('/auth/me');
      return AppUser.fromJson(response.data);
    } on DioException catch (e) {
      throw apiClient.handleError(e);
    }
  }

  Future<AppUser> updateMe({String? name, String? phone}) async {
    try {
      final response = await apiClient.dio.patch(
        '/auth/me',
        data: {
          if (name != null) 'name': name,
          if (phone != null) 'phone': phone,
        },
      );
      return AppUser.fromJson(response.data);
    } on DioException catch (e) {
      throw apiClient.handleError(e);
    }
  }

  Future<void> logout() async {
    final refreshToken = await storage.getRefreshToken();
    try {
      if (refreshToken != null) {
        await apiClient.dio.post(
          '/auth/logout',
          data: {'refreshToken': refreshToken},
        );
      }
    } on DioException catch (_) {
      // on vide quand même le stockage local même si l'appel échoue
    } finally {
      await storage.clearTokens();
    }
  }
}

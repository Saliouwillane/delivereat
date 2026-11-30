import 'package:flutter/foundation.dart';
import '../core/network/api_exception.dart';
import '../core/storage/secure_storage_service.dart';
import '../models/user.dart';
import '../repositories/auth_repository.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthProvider extends ChangeNotifier {
  final AuthRepository authRepository;
  final SecureStorageService storage;

  AuthProvider({required this.authRepository, required this.storage});

  AuthStatus status = AuthStatus.unknown;
  AppUser? currentUser;
  bool isLoading = false;
  String? errorMessage;

  /// Au démarrage : décide si on ouvre directement l'accueil (session persistante)
  Future<void> checkSession() async {
    if (!await storage.hasSession()) {
      status = AuthStatus.unauthenticated;
      notifyListeners();
      return;
    }
    try {
      currentUser = await authRepository.fetchMe();
      status = AuthStatus.authenticated;
    } catch (_) {
      // Si l'access token est expiré, l'AuthInterceptor tente déjà un refresh
      // automatique en interne. Si ça échoue vraiment (refresh token mort aussi) :
      await storage.clearTokens();
      status = AuthStatus.unauthenticated;
    }
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      currentUser = await authRepository.login(
        email: email,
        password: password,
      );
      status = AuthStatus.authenticated;
      return true;
    } on ApiException catch (e) {
      errorMessage = e.friendlyMessage;
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register(String name, String email, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      currentUser = await authRepository.register(
        name: name,
        email: email,
        password: password,
      );
      status = AuthStatus.authenticated;
      return true;
    } on ApiException catch (e) {
      errorMessage = e.friendlyMessage;
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await authRepository.logout();
    currentUser = null;
    status = AuthStatus.unauthenticated;
    notifyListeners();
  }

  /// Appelé par l'AuthInterceptor quand le refresh token est définitivement mort
  void forceLogout() {
    currentUser = null;
    status = AuthStatus.unauthenticated;
    notifyListeners();
  }
}

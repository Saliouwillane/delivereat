import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/network/api_client.dart';
import 'core/storage/secure_storage_service.dart';
import 'providers/auth_provider.dart';
import 'repositories/auth_repository.dart';
import 'screens/auth/login_screen.dart';

void main() {
  runApp(const DeliverEatApp());
}

class DeliverEatApp extends StatefulWidget {
  const DeliverEatApp({super.key});

  @override
  State<DeliverEatApp> createState() => _DeliverEatAppState();
}

class _DeliverEatAppState extends State<DeliverEatApp> {
  late final SecureStorageService _storage;
  late final ApiClient _apiClient;
  late final AuthRepository _authRepository;
  late final AuthProvider _authProvider;

  @override
  void initState() {
    super.initState();
    _storage = SecureStorageService();
    _apiClient = ApiClient(
      storage: _storage,
      onSessionExpired: () => _authProvider.forceLogout(),
    );
    _authRepository = AuthRepository(apiClient: _apiClient, storage: _storage);
    _authProvider = AuthProvider(
      authRepository: _authRepository,
      storage: _storage,
    );
    _authProvider.checkSession();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _authProvider),
        // Cart, Restaurant, Theme, etc. seront ajoutés dans les semaines suivantes
      ],
      child: MaterialApp(
        title: 'DeliverEat',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: Colors.deepOrange,
          useMaterial3: true,
        ),
        home: Consumer<AuthProvider>(
          builder: (context, auth, _) {
            switch (auth.status) {
              case AuthStatus.unknown:
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              case AuthStatus.authenticated:
                // TODO semaine 3 : remplacer par HomeScreen()
                return const Scaffold(
                  body: Center(
                    child: Text('Connecté ! (accueil arrive semaine 3)'),
                  ),
                );
              case AuthStatus.unauthenticated:
                return const LoginScreen();
            }
          },
        ),
      ),
    );
  }
}

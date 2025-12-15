import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';

/// Repository d'authentification
/// Coordonne les services d'auth et de stockage
class AuthRepository {
  final AuthService _authService;
  final StorageService _storageService;

  AuthRepository({
    required AuthService authService,
    required StorageService storageService,
  })  : _authService = authService,
        _storageService = storageService;

  /// Inscription
  Future<UserModel?> register({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      final user = await _authService.register(
        email: email,
        password: password,
        displayName: displayName,
      );

      if (user != null) {
        await _storageService.saveUser(user);
      }

      return user;
    } catch (e) {
      print('Erreur dans AuthRepository.register: $e');
      rethrow;
    }
  }

  /// Connexion
  Future<UserModel?> login({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _authService.login(
        email: email,
        password: password,
      );

      if (user != null) {
        await _storageService.saveUser(user);
      }

      return user;
    } catch (e) {
      print('Erreur dans AuthRepository.login: $e');
      rethrow;
    }
  }

  /// Déconnexion
  Future<void> logout() async {
    try {
      await _authService.logout();
      await _storageService.logout();
    } catch (e) {
      print('Erreur dans AuthRepository.logout: $e');
      rethrow;
    }
  }

  /// Récupère l'utilisateur actuel depuis le stockage local
  UserModel? getCurrentUser() {
    return _storageService.getUser();
  }

  /// Vérifie si un utilisateur est connecté
  bool isLoggedIn() {
    return _storageService.isLoggedIn();
  }

  /// Réinitialisation du mot de passe
  Future<bool> resetPassword(String email) async {
    try {
      return await _authService.resetPassword(email);
    } catch (e) {
      print('Erreur dans AuthRepository.resetPassword: $e');
      return false;
    }
  }
}
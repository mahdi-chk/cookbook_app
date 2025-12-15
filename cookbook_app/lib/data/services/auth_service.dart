import 'package:uuid/uuid.dart';
import '../models/user_model.dart';

/// Service d'authentification (version simplifiée pour le début)
/// Plus tard, vous pourrez intégrer Firebase Auth ou une API backend
class AuthService {
  // Simulation d'une base de données d'utilisateurs
  final Map<String, Map<String, dynamic>> _users = {};

  /// Inscription d'un nouvel utilisateur
  Future<UserModel?> register({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      // Simulation d'un délai réseau
      await Future.delayed(const Duration(seconds: 1));

      // Vérifie si l'email existe déjà
      if (_users.containsKey(email)) {
        throw Exception('Cet email est déjà utilisé');
      }

      // Crée un nouvel utilisateur
      const uuid = Uuid();
      final user = UserModel(
        id: uuid.v4(),
        email: email,
        displayName: displayName ?? email.split('@')[0],
        createdAt: DateTime.now(),
      );

      // Sauvegarde l'utilisateur (simulation)
      _users[email] = {
        'user': user,
        'password': password, // Dans un vrai système, il faut hasher le mot de passe!
      };

      return user;
    } catch (e) {
      print('Erreur lors de l\'inscription: $e');
      return null;
    }
  }

  /// Connexion d'un utilisateur
  Future<UserModel?> login({
    required String email,
    required String password,
  }) async {
    try {
      // Simulation d'un délai réseau
      await Future.delayed(const Duration(seconds: 1));

      // Vérifie si l'utilisateur existe
      if (!_users.containsKey(email)) {
        throw Exception('Aucun utilisateur trouvé avec cet email');
      }

      // Vérifie le mot de passe
      final userData = _users[email]!;
      if (userData['password'] != password) {
        throw Exception('Mot de passe incorrect');
      }

      return userData['user'] as UserModel;
    } catch (e) {
      print('Erreur lors de la connexion: $e');
      return null;
    }
  }

  /// Déconnexion
  Future<void> logout() async {
    // Pour l'instant, pas d'action spécifique
    // Le vrai logout sera géré par le StorageService
    await Future.delayed(const Duration(milliseconds: 500));
  }

  /// Réinitialisation du mot de passe (simulation)
  Future<bool> resetPassword(String email) async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      if (!_users.containsKey(email)) {
        throw Exception('Aucun utilisateur trouvé avec cet email');
      }

      // Dans un vrai système, envoyer un email de réinitialisation
      return true;
    } catch (e) {
      print('Erreur lors de la réinitialisation: $e');
      return false;
    }
  }
}

/// NOTE IMPORTANTE:
/// Cette implémentation est une SIMULATION pour commencer rapidement.
/// Pour un projet réel, vous devez:
/// 1. Utiliser Firebase Authentication, ou
/// 2. Créer une API backend avec authentification JWT
/// 3. JAMAIS stocker les mots de passe en clair
/// 4. Utiliser HTTPS pour toutes les communications
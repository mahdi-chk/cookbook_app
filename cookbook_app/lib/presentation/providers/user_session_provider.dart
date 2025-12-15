/*
import 'package:flutter/foundation.dart';
import '../../data/services/hive_service.dart';

/// Provider pour gérer la session utilisateur et l'initialisation de Hive
class UserSessionProvider with ChangeNotifier {
  final HiveService _hiveService;
  String? _currentUserId;
  bool _isInitialized = false;

  UserSessionProvider({required HiveService hiveService})
      : _hiveService = hiveService;

  String? get currentUserId => _currentUserId;
  bool get isInitialized => _isInitialized;

  /// Initialise Hive pour un utilisateur spécifique
  Future<void> initializeForUser(String userId) async {
    if (_currentUserId == userId && _isInitialized) {
      return; // Déjà initialisé pour cet utilisateur
    }

    try {
      await _hiveService.initForUser(userId);
      _currentUserId = userId;
      _isInitialized = true;
      notifyListeners();
    } catch (e) {
      print('Erreur lors de l\'initialisation de Hive pour l\'utilisateur: $e');
      _isInitialized = false;
      rethrow;
    }
  }

  /// Réinitialise la session (déconnexion)
  Future<void> clearSession() async {
    try {
      await _hiveService.closeBoxes();
      _currentUserId = null;
      _isInitialized = false;
      notifyListeners();
    } catch (e) {
      print('Erreur lors de la fermeture de la session: $e');
    }
  }
}
*/
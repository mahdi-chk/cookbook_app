import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user_model.dart';

/// Service de gestion du stockage local avec SharedPreferences
class StorageService {
  static const String _keyUser = 'user';
  static const String _keyIsLoggedIn = 'isLoggedIn';
  static const String _keyThemeMode = 'themeMode';

  final SharedPreferences _prefs;

  StorageService(this._prefs);

  /// Initialise le service (à appeler au démarrage de l'app)
  static Future<StorageService> init() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService(prefs);
  }

  // ============== Gestion de l'utilisateur ==============

  /// Sauvegarde l'utilisateur connecté
  Future<bool> saveUser(UserModel user) async {
    try {
      final userJson = jsonEncode(user.toJson());
      await _prefs.setString(_keyUser, userJson);
      await _prefs.setBool(_keyIsLoggedIn, true);
      return true;
    } catch (e) {
      print('Erreur lors de la sauvegarde de l\'utilisateur: $e');
      return false;
    }
  }

  /// Récupère l'utilisateur connecté
  UserModel? getUser() {
    try {
      final userJson = _prefs.getString(_keyUser);
      if (userJson != null) {
        final userMap = jsonDecode(userJson) as Map<String, dynamic>;
        return UserModel.fromJson(userMap);
      }
      return null;
    } catch (e) {
      print('Erreur lors de la récupération de l\'utilisateur: $e');
      return null;
    }
  }

  /// Vérifie si un utilisateur est connecté
  bool isLoggedIn() {
    return _prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  /// Déconnecte l'utilisateur (supprime les données)
  Future<bool> logout() async {
    try {
      await _prefs.remove(_keyUser);
      await _prefs.setBool(_keyIsLoggedIn, false);
      return true;
    } catch (e) {
      print('Erreur lors de la déconnexion: $e');
      return false;
    }
  }

  // ============== Gestion du thème ==============

  /// Sauvegarde le mode du thème (clair/sombre)
  Future<bool> saveThemeMode(bool isDark) async {
    return await _prefs.setBool(_keyThemeMode, isDark);
  }

  /// Récupère le mode du thème
  bool isDarkMode() {
    return _prefs.getBool(_keyThemeMode) ?? false;
  }

  // ============== Nettoyage ==============

  /// Efface toutes les données stockées
  Future<bool> clearAll() async {
    try {
      await _prefs.clear();
      return true;
    } catch (e) {
      print('Erreur lors du nettoyage des données: $e');
      return false;
    }
  }
}
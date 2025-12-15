import 'package:flutter/foundation.dart';

/// Provider pour gérer la navigation dans MainNavigationScreen
class NavigationProvider with ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  /// Change l'index de la navigation
  void setIndex(int index) {
    if (_currentIndex != index) {
      _currentIndex = index;
      notifyListeners();
    }
  }

  /// Navigue vers l'écran de recherche
  void goToSearch() {
    setIndex(1); // Index 1 = Recherche
  }

  /// Navigue vers l'écran d'accueil
  void goToHome() {
    setIndex(0);
  }

  /// Navigue vers les favoris
  void goToFavorites() {
    setIndex(2);
  }

  /// Navigue vers la liste de courses
  void goToShopping() {
    setIndex(3);
  }

  /// Navigue vers le profil
  void goToProfile() {
    setIndex(4);
  }
}
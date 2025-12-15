import 'package:flutter/foundation.dart';
import '../../data/models/recipe_model.dart';
import '../../data/models/favorite_recipe_model.dart';
import '../../data/repositories/favorites_repository.dart';

/// Provider gérant l'état des recettes favorites
class FavoritesProvider with ChangeNotifier {
  final FavoritesRepository _favoritesRepository;

  List<RecipeModel> _favorites = [];
  bool _isLoading = false;

  FavoritesProvider({required FavoritesRepository favoritesRepository})
      : _favoritesRepository = favoritesRepository {
    _loadFavorites();
  }

  // Getters
  List<RecipeModel> get favorites => _favorites;
  bool get isLoading => _isLoading;
  int get favoritesCount => _favorites.length;

  /// Charge tous les favoris (méthode publique)
  void loadFavorites() {
    _favorites = _favoritesRepository.getAllFavorites();
    notifyListeners();
  }

  /// Charge tous les favoris (méthode privée pour usage interne)
  void _loadFavorites() {
    _favorites = _favoritesRepository.getAllFavorites();
    notifyListeners();
  }

  /// Vérifie si une recette est en favoris
  bool isFavorite(String recipeId) {
    return _favoritesRepository.isFavorite(recipeId);
  }

  /// Toggle le statut favori d'une recette
  Future<void> toggleFavorite(RecipeModel recipe) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _favoritesRepository.toggleFavorite(recipe);
      _loadFavorites();
    } catch (e) {
      print('Erreur toggle favorite: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Ajoute aux favoris
  Future<void> addToFavorites(RecipeModel recipe) async {
    try {
      await _favoritesRepository.addToFavorites(recipe);
      _loadFavorites();
    } catch (e) {
      print('Erreur ajout favoris: $e');
      rethrow;
    }
  }

  /// Supprime des favoris
  Future<void> removeFromFavorites(String recipeId) async {
    try {
      await _favoritesRepository.removeFromFavorites(recipeId);
      _loadFavorites();
    } catch (e) {
      print('Erreur suppression favoris: $e');
      rethrow;
    }
  }

  /// Récupère les détails d'un favori
  FavoriteRecipeModel? getFavoriteDetails(String recipeId) {
    return _favoritesRepository.getFavoriteWithDetails(recipeId);
  }

  /// Met à jour la note
  Future<void> updateRating(String recipeId, double rating) async {
    try {
      await _favoritesRepository.updateRating(recipeId, rating);
      notifyListeners();
    } catch (e) {
      print('Erreur mise à jour note: $e');
      rethrow;
    }
  }

  /// Met à jour les notes
  Future<void> updateNotes(String recipeId, String notes) async {
    try {
      await _favoritesRepository.updateNotes(recipeId, notes);
      notifyListeners();
    } catch (e) {
      print('Erreur mise à jour notes: $e');
      rethrow;
    }
  }

  /// Recherche dans les favoris
  List<RecipeModel> searchFavorites(String query) {
    return _favoritesRepository.searchFavorites(query);
  }
}
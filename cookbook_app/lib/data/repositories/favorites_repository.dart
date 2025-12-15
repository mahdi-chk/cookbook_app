import '../models/recipe_model.dart';
import '../models/favorite_recipe_model.dart';
import '../services/hive_service.dart';

/// Repository pour la gestion des recettes favorites
class FavoritesRepository {
  final HiveService _hiveService;

  FavoritesRepository({required HiveService hiveService})
      : _hiveService = hiveService;

  /// Ajoute une recette aux favoris
  Future<void> addToFavorites(RecipeModel recipe) async {
    try {
      final favorite = FavoriteRecipeModel.fromRecipe(recipe);
      await _hiveService.addFavorite(favorite);
    } catch (e) {
      print('Erreur lors de l\'ajout aux favoris: $e');
      rethrow;
    }
  }

  /// Supprime une recette des favoris
  Future<void> removeFromFavorites(String recipeId) async {
    try {
      await _hiveService.removeFavorite(recipeId);
    } catch (e) {
      print('Erreur lors de la suppression des favoris: $e');
      rethrow;
    }
  }

  /// Toggle le statut favori d'une recette
  Future<void> toggleFavorite(RecipeModel recipe) async {
    if (isFavorite(recipe.id)) {
      await removeFromFavorites(recipe.id);
    } else {
      await addToFavorites(recipe);
    }
  }

  /// Vérifie si une recette est en favoris
  bool isFavorite(String recipeId) {
    return _hiveService.isFavorite(recipeId);
  }

  /// Récupère toutes les recettes favorites
  List<RecipeModel> getAllFavorites() {
    try {
      final favorites = _hiveService.getAllFavorites();
      return favorites.map((fav) => fav.toRecipe()).toList();
    } catch (e) {
      print('Erreur lors de la récupération des favoris: $e');
      return [];
    }
  }

  /// Récupère une recette favorite avec ses données supplémentaires
  FavoriteRecipeModel? getFavoriteWithDetails(String recipeId) {
    return _hiveService.getFavorite(recipeId);
  }

  /// Met à jour la note d'une recette
  Future<void> updateRating(String recipeId, double rating) async {
    try {
      await _hiveService.updateFavoriteRating(recipeId, rating);
    } catch (e) {
      print('Erreur lors de la mise à jour de la note: $e');
      rethrow;
    }
  }

  /// Met à jour les notes d'une recette
  Future<void> updateNotes(String recipeId, String notes) async {
    try {
      await _hiveService.updateFavoriteNotes(recipeId, notes);
    } catch (e) {
      print('Erreur lors de la mise à jour des notes: $e');
      rethrow;
    }
  }

  /// Compte le nombre de favoris
  int getFavoritesCount() {
    return _hiveService.getFavoritesCount();
  }

  /// Recherche dans les favoris
  List<RecipeModel> searchFavorites(String query) {
    final favorites = getAllFavorites();
    if (query.isEmpty) return favorites;

    final lowercaseQuery = query.toLowerCase();
    return favorites.where((recipe) {
      return recipe.name.toLowerCase().contains(lowercaseQuery) ||
          recipe.category?.toLowerCase().contains(lowercaseQuery) == true ||
          recipe.area?.toLowerCase().contains(lowercaseQuery) == true;
    }).toList();
  }
}
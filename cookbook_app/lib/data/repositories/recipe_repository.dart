import '../models/recipe_model.dart';
import '../models/category_model.dart';
import '../services/api_service.dart';

/// Repository des recettes
/// Coordonne les appels API et gère le cache
class RecipeRepository {
  final ApiService _apiService;
  
  // Cache simple en mémoire
  final Map<String, RecipeModel> _recipeCache = {};
  List<CategoryModel>? _categoriesCache;

  RecipeRepository({required ApiService apiService})
      : _apiService = apiService;

  /// Recherche des recettes par nom
  Future<List<RecipeModel>> searchRecipes(String query) async {
    try {
      if (query.isEmpty) {
        // Si la recherche est vide, retourne des recettes aléatoires
        return await getRandomRecipes(10);
      }

      final recipes = await _apiService.searchRecipesByName(query);
      
      // Mise en cache
      for (var recipe in recipes) {
        _recipeCache[recipe.id] = recipe;
      }

      return recipes;
    } catch (e) {
      print('Erreur dans RecipeRepository.searchRecipes: $e');
      rethrow;
    }
  }

  /// Récupère une recette par son ID
  Future<RecipeModel?> getRecipeById(String id) async {
    try {
      // Vérifie d'abord le cache
      if (_recipeCache.containsKey(id)) {
        return _recipeCache[id];
      }

      final recipe = await _apiService.getRecipeById(id);
      
      if (recipe != null) {
        _recipeCache[id] = recipe;
      }

      return recipe;
    } catch (e) {
      print('Erreur dans RecipeRepository.getRecipeById: $e');
      rethrow;
    }
  }

  /// Récupère plusieurs recettes aléatoires
  Future<List<RecipeModel>> getRandomRecipes(int count) async {
    try {
      final List<RecipeModel> recipes = [];

      for (int i = 0; i < count; i++) {
        final recipe = await _apiService.getRandomRecipe();
        if (recipe != null) {
          recipes.add(recipe);
          _recipeCache[recipe.id] = recipe;
        }
      }

      return recipes;
    } catch (e) {
      print('Erreur dans RecipeRepository.getRandomRecipes: $e');
      rethrow;
    }
  }

  /// Récupère toutes les catégories
  Future<List<CategoryModel>> getCategories() async {
    try {
      // Retourne le cache si disponible
      if (_categoriesCache != null) {
        return _categoriesCache!;
      }

      final categories = await _apiService.getCategories();
      _categoriesCache = categories;

      return categories;
    } catch (e) {
      print('Erreur dans RecipeRepository.getCategories: $e');
      rethrow;
    }
  }

  /// Filtre les recettes par catégorie
  Future<List<RecipeModel>> getRecipesByCategory(String category) async {
    try {
      return await _apiService.filterByCategory(category);
    } catch (e) {
      print('Erreur dans RecipeRepository.getRecipesByCategory: $e');
      rethrow;
    }
  }

  /// Filtre les recettes par région
  Future<List<RecipeModel>> getRecipesByArea(String area) async {
    try {
      return await _apiService.filterByArea(area);
    } catch (e) {
      print('Erreur dans RecipeRepository.getRecipesByArea: $e');
      rethrow;
    }
  }

  /// Filtre les recettes par ingrédient
  Future<List<RecipeModel>> getRecipesByIngredient(String ingredient) async {
    try {
      return await _apiService.filterByIngredient(ingredient);
    } catch (e) {
      print('Erreur dans RecipeRepository.getRecipesByIngredient: $e');
      rethrow;
    }
  }

  /// Vide le cache
  void clearCache() {
    _recipeCache.clear();
    _categoriesCache = null;
  }
}
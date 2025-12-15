import 'package:flutter/foundation.dart';
import '../../data/models/recipe_model.dart';
import '../../data/models/category_model.dart';
import '../../data/repositories/recipe_repository.dart';

/// États possibles pour les recettes
enum RecipeState {
  initial,
  loading,
  loaded,
  error,
}

/// Provider gérant l'état des recettes
class RecipeProvider with ChangeNotifier {
  final RecipeRepository _recipeRepository;

  RecipeState _state = RecipeState.initial;
  List<RecipeModel> _recipes = [];
  List<CategoryModel> _categories = [];
  RecipeModel? _selectedRecipe;
  String? _errorMessage;

  // Filtres actifs
  String? _selectedCategory;
  String? _selectedArea;
  String _searchQuery = '';

  RecipeProvider({required RecipeRepository recipeRepository})
      : _recipeRepository = recipeRepository {
    _loadInitialData();
  }

  // Getters
  RecipeState get state => _state;
  List<RecipeModel> get recipes => _recipes;
  List<CategoryModel> get categories => _categories;
  RecipeModel? get selectedRecipe => _selectedRecipe;
  String? get errorMessage => _errorMessage;
  String? get selectedCategory => _selectedCategory;
  String? get selectedArea => _selectedArea;
  String get searchQuery => _searchQuery;
  bool get isLoading => _state == RecipeState.loading;
  bool get hasError => _state == RecipeState.error;

  /// Charge les données initiales (catégories + recettes aléatoires)
  Future<void> _loadInitialData() async {
    try {
      _state = RecipeState.loading;
      notifyListeners();

      // Charge les catégories
      _categories = await _recipeRepository.getCategories();

      // Charge quelques recettes aléatoires
      _recipes = await _recipeRepository.getRandomRecipes(10);

      _state = RecipeState.loaded;
      notifyListeners();
    } catch (e) {
      _state = RecipeState.error;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// Recherche des recettes par nom
  Future<void> searchRecipes(String query) async {
    _searchQuery = query;
    _selectedCategory = null;
    _selectedArea = null;

    _state = RecipeState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _recipes = await _recipeRepository.searchRecipes(query);
      _state = RecipeState.loaded;
      notifyListeners();
    } catch (e) {
      _state = RecipeState.error;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// Filtre par catégorie
  Future<void> filterByCategory(String category) async {
    _selectedCategory = category;
    _selectedArea = null;
    _searchQuery = '';

    _state = RecipeState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _recipes = await _recipeRepository.getRecipesByCategory(category);
      _state = RecipeState.loaded;
      notifyListeners();
    } catch (e) {
      _state = RecipeState.error;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// Filtre par région
  Future<void> filterByArea(String area) async {
    _selectedArea = area;
    _selectedCategory = null;
    _searchQuery = '';

    _state = RecipeState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _recipes = await _recipeRepository.getRecipesByArea(area);
      _state = RecipeState.loaded;
      notifyListeners();
    } catch (e) {
      _state = RecipeState.error;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// Charge les détails d'une recette
  Future<void> loadRecipeDetails(String id) async {
    _state = RecipeState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _selectedRecipe = await _recipeRepository.getRecipeById(id);
      _state = RecipeState.loaded;
      notifyListeners();
    } catch (e) {
      _state = RecipeState.error;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// Recharge les recettes aléatoires
  Future<void> refreshRecipes() async {
    _searchQuery = '';
    _selectedCategory = null;
    _selectedArea = null;

    _state = RecipeState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _recipes = await _recipeRepository.getRandomRecipes(10);
      _state = RecipeState.loaded;
      notifyListeners();
    } catch (e) {
      _state = RecipeState.error;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// Réinitialise les filtres
  void clearFilters() {
    _selectedCategory = null;
    _selectedArea = null;
    _searchQuery = '';
    refreshRecipes();
  }

  /// Réinitialise l'erreur
  void clearError() {
    _errorMessage = null;
    if (_state == RecipeState.error) {
      _state = RecipeState.initial;
    }
    notifyListeners();
  }
}
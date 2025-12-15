import 'package:hive_flutter/hive_flutter.dart';
import '../models/favorite_recipe_model.dart';
import '../models/search_history_model.dart';
import '../models/shopping_item_model.dart';

/// Service de gestion de la base de données locale Hive
class HiveService {
  // Noms des boxes
  static const String _favoritesBox = 'favorites';
  static const String _searchHistoryBox = 'search_history';
  static const String _shoppingListBox = 'shopping_list';

  // Boxes
  late Box<FavoriteRecipeModel> _favorites;
  late Box<SearchHistoryModel> _searchHistory;
  late Box<ShoppingItemModel> _shoppingList;

  /// Initialise Hive et ouvre les boxes
  Future<void> init() async {
    await Hive.initFlutter();

    // Enregistre les adaptateurs
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(FavoriteRecipeModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(SearchHistoryModelAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(ShoppingItemModelAdapter());
    }

    // Ouvre les boxes
    _favorites = await Hive.openBox<FavoriteRecipeModel>(_favoritesBox);
    _searchHistory = await Hive.openBox<SearchHistoryModel>(_searchHistoryBox);
    _shoppingList = await Hive.openBox<ShoppingItemModel>(_shoppingListBox);
  }

  // ============== FAVORIS ==============

  /// Ajoute une recette aux favoris
  Future<void> addFavorite(FavoriteRecipeModel recipe) async {
    await _favorites.put(recipe.id, recipe);
  }

  /// Supprime une recette des favoris
  Future<void> removeFavorite(String recipeId) async {
    await _favorites.delete(recipeId);
  }

  /// Vérifie si une recette est en favoris
  bool isFavorite(String recipeId) {
    return _favorites.containsKey(recipeId);
  }

  /// Récupère une recette favorite
  FavoriteRecipeModel? getFavorite(String recipeId) {
    return _favorites.get(recipeId);
  }

  /// Récupère toutes les recettes favorites
  List<FavoriteRecipeModel> getAllFavorites() {
    return _favorites.values.toList()
      ..sort((a, b) => b.savedAt.compareTo(a.savedAt));
  }

  /// Met à jour la note d'une recette favorite
  Future<void> updateFavoriteRating(String recipeId, double rating) async {
    final favorite = _favorites.get(recipeId);
    if (favorite != null) {
      final updated = favorite.copyWith(rating: rating);
      await _favorites.put(recipeId, updated);
    }
  }

  /// Met à jour les notes d'une recette favorite
  Future<void> updateFavoriteNotes(String recipeId, String notes) async {
    final favorite = _favorites.get(recipeId);
    if (favorite != null) {
      final updated = favorite.copyWith(notes: notes);
      await _favorites.put(recipeId, updated);
    }
  }

  /// Compte le nombre de favoris
  int getFavoritesCount() {
    return _favorites.length;
  }

  // ============== HISTORIQUE DE RECHERCHE ==============

  /// Ajoute une recherche à l'historique
  Future<void> addSearchHistory(String query) async {
    // Évite les doublons récents
    final existing = _searchHistory.values
        .where((item) => item.query.toLowerCase() == query.toLowerCase())
        .toList();

    // Supprime les anciens doublons
    for (var item in existing) {
      await item.delete();
    }

    // Ajoute la nouvelle recherche
    final search = SearchHistoryModel(
      query: query,
      searchedAt: DateTime.now(),
    );
    await _searchHistory.add(search);

    // Garde seulement les 20 dernières recherches
    if (_searchHistory.length > 20) {
      final oldest = _searchHistory.values
          .toList()
          ..sort((a, b) => a.searchedAt.compareTo(b.searchedAt));
      await oldest.first.delete();
    }
  }

  /// Récupère l'historique de recherche
  List<SearchHistoryModel> getSearchHistory({int limit = 10}) {
    final history = _searchHistory.values.toList()
      ..sort((a, b) => b.searchedAt.compareTo(a.searchedAt));
    return history.take(limit).toList();
  }

  /// Efface l'historique de recherche
  Future<void> clearSearchHistory() async {
    await _searchHistory.clear();
  }

  // ============== LISTE DE COURSES ==============

  /// Ajoute un article à la liste de courses
  Future<void> addShoppingItem(ShoppingItemModel item) async {
    await _shoppingList.put(item.id, item);
  }

  /// Supprime un article de la liste
  Future<void> removeShoppingItem(String itemId) async {
    await _shoppingList.delete(itemId);
  }

  /// Met à jour le statut coché d'un article
  Future<void> toggleShoppingItem(String itemId) async {
    final item = _shoppingList.get(itemId);
    if (item != null) {
      item.isChecked = !item.isChecked;
      await item.save();
    }
  }

  /// Récupère tous les articles de la liste
  List<ShoppingItemModel> getAllShoppingItems() {
    return _shoppingList.values.toList()
      ..sort((a, b) {
        // Articles non cochés en premier
        if (a.isChecked != b.isChecked) {
          return a.isChecked ? 1 : -1;
        }
        return b.addedAt.compareTo(a.addedAt);
      });
  }

  /// Efface tous les articles cochés
  Future<void> clearCheckedItems() async {
    final checkedItems = _shoppingList.values
        .where((item) => item.isChecked)
        .toList();

    for (var item in checkedItems) {
      await item.delete();
    }
  }

  /// Efface toute la liste de courses
  Future<void> clearShoppingList() async {
    await _shoppingList.clear();
  }

  /// Compte les articles de la liste
  int getShoppingItemsCount() {
    return _shoppingList.values.where((item) => !item.isChecked).length;
  }

  // ============== NETTOYAGE ==============

  /// Ferme toutes les boxes
  Future<void> close() async {
    await _favorites.close();
    await _searchHistory.close();
    await _shoppingList.close();
  }

  /// Efface toutes les données
  Future<void> clearAll() async {
    await _favorites.clear();
    await _searchHistory.clear();
    await _shoppingList.clear();
  }
}
import 'package:uuid/uuid.dart';
import '../models/shopping_item_model.dart';
import '../models/recipe_model.dart';
import '../services/hive_service.dart';

/// Repository pour la gestion de la liste de courses
class ShoppingRepository {
  final HiveService _hiveService;
  final Uuid _uuid = const Uuid();

  ShoppingRepository({required HiveService hiveService})
      : _hiveService = hiveService;

  /// Ajoute un article à la liste
  Future<void> addItem({
    required String name,
    required String measure,
    String? recipeId,
    String? recipeName,
  }) async {
    try {
      final item = ShoppingItemModel(
        id: _uuid.v4(),
        name: name,
        measure: measure,
        addedAt: DateTime.now(),
        recipeId: recipeId,
        recipeName: recipeName,
      );
      await _hiveService.addShoppingItem(item);
    } catch (e) {
      print('Erreur lors de l\'ajout à la liste: $e');
      rethrow;
    }
  }

  /// Ajoute tous les ingrédients d'une recette
  Future<void> addRecipeIngredients(RecipeModel recipe) async {
    try {
      for (int i = 0; i < recipe.ingredients.length; i++) {
        await addItem(
          name: recipe.ingredients[i],
          measure: i < recipe.measures.length ? recipe.measures[i] : '',
          recipeId: recipe.id,
          recipeName: recipe.name,
        );
      }
    } catch (e) {
      print('Erreur lors de l\'ajout des ingrédients: $e');
      rethrow;
    }
  }

  /// Supprime un article
  Future<void> removeItem(String itemId) async {
    try {
      await _hiveService.removeShoppingItem(itemId);
    } catch (e) {
      print('Erreur lors de la suppression: $e');
      rethrow;
    }
  }

  /// Toggle le statut coché d'un article
  Future<void> toggleItem(String itemId) async {
    try {
      await _hiveService.toggleShoppingItem(itemId);
    } catch (e) {
      print('Erreur lors du toggle: $e');
      rethrow;
    }
  }

  /// Récupère tous les articles
  List<ShoppingItemModel> getAllItems() {
    try {
      return _hiveService.getAllShoppingItems();
    } catch (e) {
      print('Erreur lors de la récupération des articles: $e');
      return [];
    }
  }

  /// Récupère les articles non cochés
  List<ShoppingItemModel> getActiveItems() {
    return getAllItems().where((item) => !item.isChecked).toList();
  }

  /// Récupère les articles cochés
  List<ShoppingItemModel> getCheckedItems() {
    return getAllItems().where((item) => item.isChecked).toList();
  }

  /// Efface les articles cochés
  Future<void> clearChecked() async {
    try {
      await _hiveService.clearCheckedItems();
    } catch (e) {
      print('Erreur lors du nettoyage: $e');
      rethrow;
    }
  }

  /// Efface toute la liste
  Future<void> clearAll() async {
    try {
      await _hiveService.clearShoppingList();
    } catch (e) {
      print('Erreur lors du nettoyage complet: $e');
      rethrow;
    }
  }

  /// Compte les articles actifs
  int getActiveItemsCount() {
    return _hiveService.getShoppingItemsCount();
  }
}
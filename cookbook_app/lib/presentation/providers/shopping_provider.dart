import 'package:flutter/foundation.dart';
import '../../data/models/shopping_item_model.dart';
import '../../data/models/recipe_model.dart';
import '../../data/repositories/shopping_repository.dart';

/// Provider gérant l'état de la liste de courses
class ShoppingProvider with ChangeNotifier {
  final ShoppingRepository _shoppingRepository;

  List<ShoppingItemModel> _items = [];
  bool _isLoading = false;

  ShoppingProvider({required ShoppingRepository shoppingRepository})
      : _shoppingRepository = shoppingRepository {
    _loadItems();
  }

  // Getters
  List<ShoppingItemModel> get items => _items;
  List<ShoppingItemModel> get activeItems => 
      _items.where((item) => !item.isChecked).toList();
  List<ShoppingItemModel> get checkedItems => 
      _items.where((item) => item.isChecked).toList();
  bool get isLoading => _isLoading;
  int get activeItemsCount => activeItems.length;
  int get totalItemsCount => _items.length;

  /// Charge tous les articles (méthode publique)
  void loadItems() {
    _items = _shoppingRepository.getAllItems();
    notifyListeners();
  }

  /// Charge tous les articles (méthode privée pour usage interne)
  void _loadItems() {
    _items = _shoppingRepository.getAllItems();
    notifyListeners();
  }

  /// Ajoute un article
  Future<void> addItem({
    required String name,
    required String measure,
    String? recipeId,
    String? recipeName,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _shoppingRepository.addItem(
        name: name,
        measure: measure,
        recipeId: recipeId,
        recipeName: recipeName,
      );
      _loadItems();
    } catch (e) {
      print('Erreur ajout article: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Ajoute les ingrédients d'une recette
  Future<void> addRecipeIngredients(RecipeModel recipe) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _shoppingRepository.addRecipeIngredients(recipe);
      _loadItems();
    } catch (e) {
      print('Erreur ajout ingrédients: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Supprime un article
  Future<void> removeItem(String itemId) async {
    try {
      await _shoppingRepository.removeItem(itemId);
      _loadItems();
    } catch (e) {
      print('Erreur suppression article: $e');
      rethrow;
    }
  }

  /// Toggle le statut d'un article
  Future<void> toggleItem(String itemId) async {
    try {
      await _shoppingRepository.toggleItem(itemId);
      _loadItems();
    } catch (e) {
      print('Erreur toggle article: $e');
      rethrow;
    }
  }

  /// Efface les articles cochés
  Future<void> clearChecked() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _shoppingRepository.clearChecked();
      _loadItems();
    } catch (e) {
      print('Erreur nettoyage: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Efface toute la liste
  Future<void> clearAll() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _shoppingRepository.clearAll();
      _loadItems();
    } catch (e) {
      print('Erreur nettoyage complet: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
import 'package:hive/hive.dart';

part 'shopping_item_model.g.dart';

/// Modèle pour un article de la liste de courses
@HiveType(typeId: 2)
class ShoppingItemModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String measure;

  @HiveField(3)
  bool isChecked;

  @HiveField(4)
  final DateTime addedAt;

  @HiveField(5)
  String? recipeId;

  @HiveField(6)
  String? recipeName;

  ShoppingItemModel({
    required this.id,
    required this.name,
    required this.measure,
    this.isChecked = false,
    required this.addedAt,
    this.recipeId,
    this.recipeName,
  });

  /// Crée une copie avec des modifications
  ShoppingItemModel copyWith({
    String? id,
    String? name,
    String? measure,
    bool? isChecked,
    DateTime? addedAt,
    String? recipeId,
    String? recipeName,
  }) {
    return ShoppingItemModel(
      id: id ?? this.id,
      name: name ?? this.name,
      measure: measure ?? this.measure,
      isChecked: isChecked ?? this.isChecked,
      addedAt: addedAt ?? this.addedAt,
      recipeId: recipeId ?? this.recipeId,
      recipeName: recipeName ?? this.recipeName,
    );
  }
}

/// NOTE: Après avoir créé ce fichier, exécutez :
/// flutter packages pub run build_runner build --delete-conflicting-outputs
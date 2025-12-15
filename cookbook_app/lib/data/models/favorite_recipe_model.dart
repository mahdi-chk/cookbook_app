import 'package:hive/hive.dart';
import 'recipe_model.dart';

part 'favorite_recipe_model.g.dart';

/// Modèle pour les recettes favorites stockées localement
@HiveType(typeId: 0)
class FavoriteRecipeModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String? category;

  @HiveField(3)
  final String? area;

  @HiveField(4)
  final String instructions;

  @HiveField(5)
  final String thumbnail;

  @HiveField(6)
  final String? tags;

  @HiveField(7)
  final String? youtubeUrl;

  @HiveField(8)
  final List<String> ingredients;

  @HiveField(9)
  final List<String> measures;

  @HiveField(10)
  final String? source;

  @HiveField(11)
  final DateTime savedAt;

  @HiveField(12)
  double? rating;

  @HiveField(13)
  String? notes;

  FavoriteRecipeModel({
    required this.id,
    required this.name,
    this.category,
    this.area,
    required this.instructions,
    required this.thumbnail,
    this.tags,
    this.youtubeUrl,
    required this.ingredients,
    required this.measures,
    this.source,
    required this.savedAt,
    this.rating,
    this.notes,
  });

  /// Crée un FavoriteRecipeModel à partir d'un RecipeModel
  factory FavoriteRecipeModel.fromRecipe(RecipeModel recipe) {
    return FavoriteRecipeModel(
      id: recipe.id,
      name: recipe.name,
      category: recipe.category,
      area: recipe.area,
      instructions: recipe.instructions,
      thumbnail: recipe.thumbnail,
      tags: recipe.tags,
      youtubeUrl: recipe.youtubeUrl,
      ingredients: recipe.ingredients,
      measures: recipe.measures,
      source: recipe.source,
      savedAt: DateTime.now(),
    );
  }

  /// Convertit en RecipeModel
  RecipeModel toRecipe() {
    return RecipeModel(
      id: id,
      name: name,
      category: category,
      area: area,
      instructions: instructions,
      thumbnail: thumbnail,
      tags: tags,
      youtubeUrl: youtubeUrl,
      ingredients: ingredients,
      measures: measures,
      source: source,
    );
  }

  /// Crée une copie avec des modifications
  FavoriteRecipeModel copyWith({
    String? id,
    String? name,
    String? category,
    String? area,
    String? instructions,
    String? thumbnail,
    String? tags,
    String? youtubeUrl,
    List<String>? ingredients,
    List<String>? measures,
    String? source,
    DateTime? savedAt,
    double? rating,
    String? notes,
  }) {
    return FavoriteRecipeModel(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      area: area ?? this.area,
      instructions: instructions ?? this.instructions,
      thumbnail: thumbnail ?? this.thumbnail,
      tags: tags ?? this.tags,
      youtubeUrl: youtubeUrl ?? this.youtubeUrl,
      ingredients: ingredients ?? this.ingredients,
      measures: measures ?? this.measures,
      source: source ?? this.source,
      savedAt: savedAt ?? this.savedAt,
      rating: rating ?? this.rating,
      notes: notes ?? this.notes,
    );
  }
}

/// NOTE: Après avoir créé ce fichier, exécutez :
/// flutter packages pub run build_runner build --delete-conflicting-outputs
/// Cette commande générera automatiquement le fichier .g.dart nécessaire

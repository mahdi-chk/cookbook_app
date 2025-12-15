/// Modèle représentant une recette de cuisine
class RecipeModel {
  final String id;
  final String name;
  final String? category;
  final String? area;
  final String instructions;
  final String thumbnail;
  final String? tags;
  final String? youtubeUrl;
  final List<String> ingredients;
  final List<String> measures;
  final String? source;

  RecipeModel({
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
  });

  /// Crée un RecipeModel à partir d'un JSON de TheMealDB
  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    // Extraction des ingrédients et mesures
    final List<String> ingredients = [];
    final List<String> measures = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        ingredients.add(ingredient.toString().trim());
        measures.add(measure?.toString().trim() ?? '');
      }
    }

    return RecipeModel(
      id: json['idMeal']?.toString() ?? '',
      name: json['strMeal']?.toString() ?? '',
      category: json['strCategory']?.toString(),
      area: json['strArea']?.toString(),
      instructions: json['strInstructions']?.toString() ?? '',
      thumbnail: json['strMealThumb']?.toString() ?? '',
      tags: json['strTags']?.toString(),
      youtubeUrl: json['strYoutube']?.toString(),
      ingredients: ingredients,
      measures: measures,
      source: json['strSource']?.toString(),
    );
  }

  /// Convertit le RecipeModel en JSON
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {
      'idMeal': id,
      'strMeal': name,
      'strCategory': category,
      'strArea': area,
      'strInstructions': instructions,
      'strMealThumb': thumbnail,
      'strTags': tags,
      'strYoutube': youtubeUrl,
      'strSource': source,
    };

    // Ajoute les ingrédients et mesures
    for (int i = 0; i < ingredients.length && i < 20; i++) {
      json['strIngredient${i + 1}'] = ingredients[i];
      json['strMeasure${i + 1}'] = i < measures.length ? measures[i] : '';
    }

    return json;
  }

  /// Crée une copie avec des modifications
  RecipeModel copyWith({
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
  }) {
    return RecipeModel(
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
    );
  }

  /// Retourne les tags sous forme de liste
  List<String> get tagsList {
    if (tags == null || tags!.isEmpty) return [];
    return tags!.split(',').map((t) => t.trim()).toList();
  }

  @override
  String toString() {
    return 'RecipeModel(id: $id, name: $name, category: $category, area: $area)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RecipeModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
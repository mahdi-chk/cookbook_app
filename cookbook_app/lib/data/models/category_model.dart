/// Modèle représentant une catégorie de recette
class CategoryModel {
  final String id;
  final String name;
  final String thumbnail;
  final String description;

  CategoryModel({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.description,
  });

  /// Crée un CategoryModel à partir d'un JSON
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['idCategory']?.toString() ?? '',
      name: json['strCategory']?.toString() ?? '',
      thumbnail: json['strCategoryThumb']?.toString() ?? '',
      description: json['strCategoryDescription']?.toString() ?? '',
    );
  }

  /// Convertit le CategoryModel en JSON
  Map<String, dynamic> toJson() {
    return {
      'idCategory': id,
      'strCategory': name,
      'strCategoryThumb': thumbnail,
      'strCategoryDescription': description,
    };
  }

  @override
  String toString() {
    return 'CategoryModel(id: $id, name: $name)';
  }
}
import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../models/recipe_model.dart';
import '../models/category_model.dart';

/// Service de communication avec l'API TheMealDB
class ApiService {
  late final Dio _dio;

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: ApiConstants.connectionTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
        },
      ),
    );

    // Intercepteur pour le logging (utile pour le debug)
    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
        logPrint: (obj) => print('[API] $obj'),
      ),
    );
  }

  /// Recherche des recettes par nom
  Future<List<RecipeModel>> searchRecipesByName(String query) async {
    try {
      final response = await _dio.get(
        ApiConstants.searchByName,
        queryParameters: {ApiConstants.paramSearch: query},
      );

      if (response.data['meals'] == null) {
        return [];
      }

      final List<dynamic> mealsJson = response.data['meals'];
      return mealsJson.map((json) => RecipeModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Recherche des recettes par première lettre
  Future<List<RecipeModel>> searchRecipesByFirstLetter(String letter) async {
    try {
      final response = await _dio.get(
        ApiConstants.searchByFirstLetter,
        queryParameters: {ApiConstants.paramFirstLetter: letter},
      );

      if (response.data['meals'] == null) {
        return [];
      }

      final List<dynamic> mealsJson = response.data['meals'];
      return mealsJson.map((json) => RecipeModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Récupère une recette par son ID
  Future<RecipeModel?> getRecipeById(String id) async {
    try {
      final response = await _dio.get(
        ApiConstants.lookupById,
        queryParameters: {ApiConstants.paramId: id},
      );

      if (response.data['meals'] == null) {
        return null;
      }

      final List<dynamic> mealsJson = response.data['meals'];
      if (mealsJson.isEmpty) return null;

      return RecipeModel.fromJson(mealsJson[0]);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Récupère une recette aléatoire
  Future<RecipeModel?> getRandomRecipe() async {
    try {
      final response = await _dio.get(ApiConstants.randomMeal);

      if (response.data['meals'] == null) {
        return null;
      }

      final List<dynamic> mealsJson = response.data['meals'];
      if (mealsJson.isEmpty) return null;

      return RecipeModel.fromJson(mealsJson[0]);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Récupère toutes les catégories
  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await _dio.get(ApiConstants.categories);

      if (response.data['categories'] == null) {
        return [];
      }

      final List<dynamic> categoriesJson = response.data['categories'];
      return categoriesJson
          .map((json) => CategoryModel.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Filtre les recettes par catégorie
  Future<List<RecipeModel>> filterByCategory(String category) async {
    try {
      final response = await _dio.get(
        ApiConstants.filterByCategory,
        queryParameters: {ApiConstants.paramCategory: category},
      );

      if (response.data['meals'] == null) {
        return [];
      }

      final List<dynamic> mealsJson = response.data['meals'];
      
      // Note: L'endpoint filter retourne seulement id, name, et thumbnail
      // Pour avoir les détails complets, il faut faire une requête par recette
      return mealsJson.map((json) {
        return RecipeModel(
          id: json['idMeal']?.toString() ?? '',
          name: json['strMeal']?.toString() ?? '',
          thumbnail: json['strMealThumb']?.toString() ?? '',
          instructions: '',
          ingredients: [],
          measures: [],
        );
      }).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Filtre les recettes par région
  Future<List<RecipeModel>> filterByArea(String area) async {
    try {
      final response = await _dio.get(
        ApiConstants.filterByArea,
        queryParameters: {ApiConstants.paramArea: area},
      );

      if (response.data['meals'] == null) {
        return [];
      }

      final List<dynamic> mealsJson = response.data['meals'];
      
      return mealsJson.map((json) {
        return RecipeModel(
          id: json['idMeal']?.toString() ?? '',
          name: json['strMeal']?.toString() ?? '',
          thumbnail: json['strMealThumb']?.toString() ?? '',
          instructions: '',
          ingredients: [],
          measures: [],
        );
      }).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Filtre les recettes par ingrédient
  Future<List<RecipeModel>> filterByIngredient(String ingredient) async {
    try {
      final response = await _dio.get(
        ApiConstants.filterByIngredient,
        queryParameters: {ApiConstants.paramIngredient: ingredient},
      );

      if (response.data['meals'] == null) {
        return [];
      }

      final List<dynamic> mealsJson = response.data['meals'];
      
      return mealsJson.map((json) {
        return RecipeModel(
          id: json['idMeal']?.toString() ?? '',
          name: json['strMeal']?.toString() ?? '',
          thumbnail: json['strMealThumb']?.toString() ?? '',
          instructions: '',
          ingredients: [],
          measures: [],
        );
      }).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Gestion des erreurs Dio
  Exception _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception('Délai de connexion dépassé. Vérifiez votre connexion internet.');
      
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        if (statusCode != null) {
          if (statusCode >= 500) {
            return Exception('Erreur serveur. Réessayez plus tard.');
          } else if (statusCode >= 400) {
            return Exception('Requête invalide.');
          }
        }
        return Exception('Erreur lors de la récupération des données.');
      
      case DioExceptionType.cancel:
        return Exception('Requête annulée.');
      
      case DioExceptionType.connectionError:
        return Exception('Pas de connexion internet.');
      
      default:
        return Exception('Une erreur inattendue s\'est produite.');
    }
  }
}
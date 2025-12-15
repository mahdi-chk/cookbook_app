/// Constantes pour l'API TheMealDB
class ApiConstants {
  // Base URL
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';
  
  // Endpoints
  static const String searchByName = '/search.php';
  static const String searchByFirstLetter = '/search.php';
  static const String lookupById = '/lookup.php';
  static const String randomMeal = '/random.php';
  static const String categories = '/categories.php';
  static const String listCategories = '/list.php?c=list';
  static const String listAreas = '/list.php?a=list';
  static const String filterByCategory = '/filter.php';
  static const String filterByArea = '/filter.php';
  static const String filterByIngredient = '/filter.php';
  
  // Query parameters
  static const String paramSearch = 's';
  static const String paramFirstLetter = 'f';
  static const String paramId = 'i';
  static const String paramCategory = 'c';
  static const String paramArea = 'a';
  static const String paramIngredient = 'i';
  
  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}

/// Catégories de recettes disponibles
class MealCategories {
  static const List<String> all = [
    'Beef',
    'Chicken',
    'Dessert',
    'Lamb',
    'Miscellaneous',
    'Pasta',
    'Pork',
    'Seafood',
    'Side',
    'Starter',
    'Vegan',
    'Vegetarian',
    'Breakfast',
    'Goat',
  ];
}

/// Origines des recettes
class MealAreas {
  static const List<String> all = [
    'American',
    'British',
    'Canadian',
    'Chinese',
    'Croatian',
    'Dutch',
    'Egyptian',
    'Filipino',
    'French',
    'Greek',
    'Indian',
    'Irish',
    'Italian',
    'Jamaican',
    'Japanese',
    'Kenyan',
    'Malaysian',
    'Mexican',
    'Moroccan',
    'Polish',
    'Portuguese',
    'Russian',
    'Spanish',
    'Thai',
    'Tunisian',
    'Turkish',
    'Ukrainian',
    'Vietnamese',
  ];
}
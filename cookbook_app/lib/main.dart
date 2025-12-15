import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Core
import 'core/theme/app_theme.dart';
import 'core/constants/app_strings.dart';
import 'core/constants/app_routes.dart';

// Data
import 'data/services/auth_service.dart';
import 'data/services/storage_service.dart';
import 'data/services/api_service.dart';
import 'data/services/hive_service.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/recipe_repository.dart';
import 'data/repositories/favorites_repository.dart';
import 'data/repositories/shopping_repository.dart';

// Presentation
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/recipe_provider.dart';
import 'presentation/providers/favorites_provider.dart';
import 'presentation/providers/shopping_provider.dart';
import 'presentation/providers/navigation_provider.dart';
import 'presentation/screens/splash/splash_screen.dart';
import 'presentation/screens/auth/login_screen.dart';
import 'presentation/screens/auth/register_screen.dart';
import 'presentation/screens/main_navigation_screen.dart';
import 'presentation/screens/recipe/recipe_detail_screen.dart';

void main() async {
  // Assure l'initialisation de Flutter
  WidgetsFlutterBinding.ensureInitialized();

  // Initialise les services
  final storageService = await StorageService.init();
  final hiveService = HiveService();
  await hiveService.init();
  
  final authService = AuthService();
  final apiService = ApiService();

  // Initialise les repositories
  final authRepository = AuthRepository(
    authService: authService,
    storageService: storageService,
  );
  final recipeRepository = RecipeRepository(apiService: apiService);
  final favoritesRepository = FavoritesRepository(hiveService: hiveService);
  final shoppingRepository = ShoppingRepository(hiveService: hiveService);

  runApp(MyApp(
    authRepository: authRepository,
    recipeRepository: recipeRepository,
    favoritesRepository: favoritesRepository,
    shoppingRepository: shoppingRepository,
  ));
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;
  final RecipeRepository recipeRepository;
  final FavoritesRepository favoritesRepository;
  final ShoppingRepository shoppingRepository;

  const MyApp({
    super.key,
    required this.authRepository,
    required this.recipeRepository,
    required this.favoritesRepository,
    required this.shoppingRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Provider d'authentification
        ChangeNotifierProvider(
          create: (_) => AuthProvider(authRepository: authRepository),
        ),
        // Provider de recettes
        ChangeNotifierProvider(
          create: (_) => RecipeProvider(recipeRepository: recipeRepository),
        ),
        // Provider de favoris
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider(favoritesRepository: favoritesRepository),
        ),
        // Provider de liste de courses
        ChangeNotifierProvider(
          create: (_) => ShoppingProvider(shoppingRepository: shoppingRepository),
        ),
        // Provider de navigation
        ChangeNotifierProvider(
          create: (_) => NavigationProvider(),
        ),
      ],
      child: Consumer<AuthProvider>(
        builder: (context, authProvider, _) {
          return MaterialApp(
            title: AppStrings.appName,
            debugShowCheckedModeBanner: false,
            
            // Thèmes
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.light, // TODO: Ajouter gestion du thème
            
            // Routes
            initialRoute: AppRoutes.splash,
            routes: {
              AppRoutes.splash: (context) => const SplashScreen(),
              AppRoutes.login: (context) => const LoginScreen(),
              AppRoutes.register: (context) => const RegisterScreen(),
              AppRoutes.home: (context) => const MainNavigationScreen(),
              '/shopping-list': (context) => const MainNavigationScreen(),
            },
            
            // Route avec arguments
            onGenerateRoute: (settings) {
              if (settings.name == AppRoutes.recipeDetail) {
                final recipeId = settings.arguments as String;
                return MaterialPageRoute(
                  builder: (context) => RecipeDetailScreen(recipeId: recipeId),
                );
              }
              return null;
            },
            
            // Route inconnue
            onUnknownRoute: (settings) {
              return MaterialPageRoute(
                builder: (context) => const SplashScreen(),
              );
            },
          );
        },
      ),
    );
  }
}
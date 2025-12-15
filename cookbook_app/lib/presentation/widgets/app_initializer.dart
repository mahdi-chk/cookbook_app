/*
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/user_session_provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/shopping_provider.dart';

/// Widget qui initialise l'application et gère la synchronisation
/// entre l'authentification et Hive
class AppInitializer extends StatefulWidget {
  final Widget child;

  const AppInitializer({
    super.key,
    required this.child,
  });

  @override
  State<AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends State<AppInitializer> {
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setupAuthCallback();
    });
  }

  void _setupAuthCallback() {
    final authProvider = context.read<AuthProvider>();
    final userSessionProvider = context.read<UserSessionProvider>();
    final favoritesProvider = context.read<FavoritesProvider>();
    final shoppingProvider = context.read<ShoppingProvider>();

    // Connecter le callback d'authentification
    authProvider.onUserAuthenticated = (userId) async {
      try {
        // Initialiser Hive pour cet utilisateur
        await userSessionProvider.initializeForUser(userId);
        
        // Attendre un peu que Hive soit prêt
        await Future.delayed(const Duration(milliseconds: 100));
        
        // Recharger les données
        favoritesProvider.loadFavorites();
        shoppingProvider.loadItems();
        
        setState(() {
          _initialized = true;
        });
      } catch (e) {
        print('Erreur lors de l\'initialisation: $e');
      }
    };
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
*/

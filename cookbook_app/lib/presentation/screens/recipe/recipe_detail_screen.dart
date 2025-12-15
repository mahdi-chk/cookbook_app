import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/share_helper.dart';
import '../../providers/recipe_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/shopping_provider.dart';
import '../../widgets/loading_widget.dart';
import '../timer/cooking_timer_screen.dart';
import '../../../data/models/recipe_model.dart';


/// Écran de détails d'une recette
class RecipeDetailScreen extends StatefulWidget {
  final String recipeId;

  const RecipeDetailScreen({
    super.key,
    required this.recipeId,
  });

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Charge les détails de la recette
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RecipeProvider>().loadRecipeDetails(widget.recipeId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<RecipeProvider>(
        builder: (context, recipeProvider, _) {
          if (recipeProvider.isLoading) {
            return const LoadingWidget(message: 'Chargement de la recette...');
          }

          if (recipeProvider.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 64,
                      color: AppColors.error,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      recipeProvider.errorMessage ?? 'Erreur de chargement',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Retour'),
                    ),
                  ],
                ),
              ),
            );
          }

          final recipe = recipeProvider.selectedRecipe;
          if (recipe == null) {
            return const Center(child: Text('Recette introuvable'));
          }

          return CustomScrollView(
            slivers: [
              // AppBar avec image
              SliverAppBar(
                expandedHeight: 300,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    recipe.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          offset: Offset(0, 1),
                          blurRadius: 3,
                          color: Colors.black45,
                        ),
                      ],
                    ),
                  ),
                  background: CachedNetworkImage(
                    imageUrl: recipe.thumbnail,
                    fit: BoxFit.cover,
                  ),
                ),
                actions: [
                  // Bouton favori
                  Consumer<FavoritesProvider>(
                    builder: (context, favProvider, _) {
                      final isFav = favProvider.isFavorite(recipe.id);
                      return IconButton(
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                        ),
                        onPressed: () {
                          favProvider.toggleFavorite(recipe);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isFav
                                    ? 'Retiré des favoris'
                                    : 'Ajouté aux favoris',
                              ),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                      );
                    },
                  ),
                  // Bouton liste de courses
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () => _showAddToShoppingListDialog(recipe),
                  ),
                  // Bouton partage
                  IconButton(
                    icon: const Icon(Icons.share),
                    onPressed: () => ShareHelper.showShareOptions(context, recipe),
                  ),
                  // Bouton timer
                  IconButton(
                    icon: const Icon(Icons.timer),
                    onPressed: () => _navigateToTimer(recipe),
                  ),
                ],
              ),

              // Contenu
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Informations principales
                      Row(
                        children: [
                          if (recipe.category != null) ...[
                            _buildInfoChip(
                              Icons.category,
                              recipe.category!,
                              AppColors.primary,
                            ),
                            const SizedBox(width: 8),
                          ],
                          if (recipe.area != null)
                            _buildInfoChip(
                              Icons.public,
                              recipe.area!,
                              AppColors.secondary,
                            ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Ingrédients
                      _buildSection(
                        title: 'Ingrédients',
                        icon: Icons.shopping_basket,
                        child: Column(
                          children: List.generate(
                            recipe.ingredients.length,
                            (index) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Row(
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: AppColors.primary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      recipe.ingredients[index],
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                  ),
                                  Text(
                                    recipe.measures[index],
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: AppColors.textSecondary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Instructions
                      _buildSection(
                        title: 'Instructions',
                        icon: Icons.menu_book,
                        child: Text(
                          recipe.instructions,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.6,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Liens additionnels
                      if (recipe.youtubeUrl != null || recipe.source != null)
                        _buildSection(
                          title: 'Plus d\'informations',
                          icon: Icons.link,
                          child: Column(
                            children: [
                              if (recipe.youtubeUrl != null) ...[
                                _buildLinkButton(
                                  icon: Icons.play_circle_outline,
                                  label: 'Voir sur YouTube',
                                  onTap: () => _launchUrl(recipe.youtubeUrl!),
                                ),
                                const SizedBox(height: 8),
                              ],
                              if (recipe.source != null)
                                _buildLinkButton(
                                  icon: Icons.open_in_browser,
                                  label: 'Recette originale',
                                  onTap: () => _launchUrl(recipe.source!),
                                ),
                            ],
                          ),
                        ),

                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        child,
      ],
    );
  }

  Widget _buildLinkButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToTimer(RecipeModel recipe) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CookingTimerScreen(recipeName: recipe.name),
      ),
    );
  }

  void _showAddToShoppingListDialog(RecipeModel recipe) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ajouter à la liste de courses'),
        content: const Text(
          'Voulez-vous ajouter tous les ingrédients de cette recette à votre liste de courses ?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              context.read<ShoppingProvider>().addRecipeIngredients(recipe);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${recipe.ingredients.length} ingrédients ajoutés'),
                  action: SnackBarAction(
                    label: 'Voir',
                    onPressed: () {
                      Navigator.of(context).pushNamed('/shopping-list');
                    },
                  ),
                ),
              );
            },
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Impossible d\'ouvrir le lien')),
        );
      }
    }
  }
}
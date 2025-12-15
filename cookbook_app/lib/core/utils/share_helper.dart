import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../data/models/recipe_model.dart';
import '../constants/app_colors.dart';

/// Helper pour le partage de recettes
class ShareHelper {
  
  /// Génère un texte formaté pour une recette
  static String formatRecipeForSharing(RecipeModel recipe) {
    final buffer = StringBuffer();
    
    // En-tête
    buffer.writeln('🍽️ ${recipe.name}');
    buffer.writeln('');
    
    // Informations
    if (recipe.category != null) {
      buffer.writeln('📂 Catégorie: ${recipe.category}');
    }
    if (recipe.area != null) {
      buffer.writeln('🌍 Origine: ${recipe.area}');
    }
    buffer.writeln('');
    
    // Ingrédients
    buffer.writeln('🛒 INGRÉDIENTS:');
    for (int i = 0; i < recipe.ingredients.length; i++) {
      final measure = i < recipe.measures.length ? recipe.measures[i] : '';
      buffer.writeln('• ${recipe.ingredients[i]} ${measure}');
    }
    buffer.writeln('');
    
    // Instructions
    buffer.writeln('👨‍🍳 INSTRUCTIONS:');
    buffer.writeln(recipe.instructions);
    buffer.writeln('');
    
    // Liens
    if (recipe.youtubeUrl != null) {
      buffer.writeln('🎥 Vidéo: ${recipe.youtubeUrl}');
    }
    if (recipe.source != null) {
      buffer.writeln('🔗 Source: ${recipe.source}');
    }
    
    buffer.writeln('');
    buffer.writeln('───────────────────────');
    buffer.writeln('Partagé depuis CookBook App 📱');
    
    return buffer.toString();
  }

  /// Copie la recette dans le presse-papiers
  static Future<void> copyToClipboard(
    BuildContext context,
    RecipeModel recipe,
  ) async {
    final text = formatRecipeForSharing(recipe);
    await Clipboard.setData(ClipboardData(text: text));
    
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 8),
              Text('Recette copiée dans le presse-papiers'),
            ],
          ),
          backgroundColor: AppColors.success,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  /// Affiche les options de partage
  static void showShareOptions(
    BuildContext context,
    RecipeModel recipe,
  ) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            
            // Titre
            Text(
              'Partager "${recipe.name}"',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 24),
            
            // Options
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.copy, color: AppColors.primary),
              ),
              title: const Text('Copier le texte'),
              subtitle: const Text('Copier dans le presse-papiers'),
              onTap: () {
                Navigator.pop(context);
                copyToClipboard(context, recipe);
              },
            ),
            
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.info.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.link, color: AppColors.info),
              ),
              title: const Text('Copier le lien'),
              subtitle: const Text('Partager l\'URL de la recette'),
              onTap: () {
                Navigator.pop(context);
                _copyRecipeLink(context, recipe);
              },
            ),
            
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.share, color: AppColors.success),
              ),
              title: const Text('Partager'),
              subtitle: const Text('Partager via d\'autres applications'),
              onTap: () {
                Navigator.pop(context);
                _shareViaSystem(context, recipe);
              },
            ),
          ],
        ),
      ),
    );
  }

  /// Copie le lien de la recette
  static Future<void> _copyRecipeLink(
    BuildContext context,
    RecipeModel recipe,
  ) async {
    // Pour TheMealDB, le lien direct vers la recette
    final link = 'https://www.themealdb.com/meal/${recipe.id}';
    await Clipboard.setData(ClipboardData(text: link));
    
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 8),
              Text('Lien copié'),
            ],
          ),
          backgroundColor: AppColors.success,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  /// Partage via le système (nécessite share_plus package)
  static void _shareViaSystem(
    BuildContext context,
    RecipeModel recipe,
  ) {
    // Note: Pour utiliser le partage système natif, ajoutez le package share_plus
    // Pour l'instant, on utilise la copie dans le presse-papiers
    copyToClipboard(context, recipe);
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Pour le partage natif, ajoutez le package share_plus',
        ),
        duration: Duration(seconds: 3),
      ),
    );
  }

  /// Génère un texte court pour les réseaux sociaux
  static String formatForSocialMedia(RecipeModel recipe) {
    final buffer = StringBuffer();
    
    buffer.writeln('🍽️ ${recipe.name}');
    buffer.writeln('');
    
    if (recipe.category != null) {
      buffer.write('#${recipe.category!.replaceAll(' ', '')} ');
    }
    if (recipe.area != null) {
      buffer.write('#${recipe.area!.replaceAll(' ', '')} ');
    }
    buffer.writeln('#Recette #Cuisine');
    
    if (recipe.youtubeUrl != null) {
      buffer.writeln('');
      buffer.writeln('🎥 ${recipe.youtubeUrl}');
    }
    
    return buffer.toString();
  }
}
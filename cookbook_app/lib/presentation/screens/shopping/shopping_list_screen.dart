import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../providers/shopping_provider.dart';

/// Écran de la liste de courses
class ShoppingListScreen extends StatefulWidget {
  const ShoppingListScreen({super.key});

  @override
  State<ShoppingListScreen> createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _measureController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _measureController.dispose();
    super.dispose();
  }

  void _showAddItemDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ajouter un article'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nom de l\'ingrédient',
                hintText: 'Ex: Tomates',
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _measureController,
              decoration: const InputDecoration(
                labelText: 'Quantité',
                hintText: 'Ex: 500g',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              if (_nameController.text.isNotEmpty) {
                context.read<ShoppingProvider>().addItem(
                      name: _nameController.text.trim(),
                      measure: _measureController.text.trim(),
                    );
                _nameController.clear();
                _measureController.clear();
                Navigator.of(context).pop();
              }
            },
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );
  }

  void _showClearDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Effacer la liste'),
        content: const Text(
          'Voulez-vous effacer tous les articles de la liste ?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              context.read<ShoppingProvider>().clearAll();
              Navigator.of(context).pop();
            },
            child: const Text(
              'Effacer',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste de courses'),
        actions: [
          Consumer<ShoppingProvider>(
            builder: (context, provider, _) {
              if (provider.checkedItems.isNotEmpty) {
                return IconButton(
                  icon: const Icon(Icons.delete_sweep),
                  onPressed: () {
                    provider.clearChecked();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Articles cochés supprimés'),
                      ),
                    );
                  },
                  tooltip: 'Supprimer les articles cochés',
                );
              }
              if (provider.totalItemsCount > 0) {
                return IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: _showClearDialog,
                  tooltip: 'Tout effacer',
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: Consumer<ShoppingProvider>(
        builder: (context, shoppingProvider, _) {
          if (shoppingProvider.items.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 80,
                    color: AppColors.textSecondary.withOpacity(0.5),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Liste de courses vide',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Ajoutez des articles à votre liste',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              // Compteur
              Container(
                padding: const EdgeInsets.all(16),
                color: AppColors.primary.withOpacity(0.1),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_basket,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${shoppingProvider.activeItemsCount} article(s) restant(s)',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),

              // Liste d'articles
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: shoppingProvider.items.length,
                  itemBuilder: (context, index) {
                    final item = shoppingProvider.items[index];
                    return Dismissible(
                      key: Key(item.id),
                      background: Container(
                        color: AppColors.error,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 16),
                        child: const Icon(
                          Icons.delete,
                          color: Colors.white,
                        ),
                      ),
                      direction: DismissDirection.endToStart,
                      onDismissed: (_) {
                        shoppingProvider.removeItem(item.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${item.name} supprimé'),
                            action: SnackBarAction(
                              label: 'Annuler',
                              onPressed: () {
                                // TODO: Implémenter l'annulation
                              },
                            ),
                          ),
                        );
                      },
                      child: Card(
                        child: CheckboxListTile(
                          value: item.isChecked,
                          onChanged: (_) {
                            shoppingProvider.toggleItem(item.id);
                          },
                          title: Text(
                            item.name,
                            style: TextStyle(
                              decoration: item.isChecked
                                  ? TextDecoration.lineThrough
                                  : null,
                              color: item.isChecked
                                  ? AppColors.textSecondary
                                  : AppColors.textPrimary,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (item.measure.isNotEmpty)
                                Text(
                                  item.measure,
                                  style: TextStyle(
                                    color: item.isChecked
                                        ? AppColors.textSecondary
                                        : AppColors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              if (item.recipeName != null)
                                Text(
                                  'De: ${item.recipeName}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                            ],
                          ),
                          secondary: Icon(
                            item.isChecked
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            color: item.isChecked
                                ? AppColors.success
                                : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddItemDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
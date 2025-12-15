import 'package:hive/hive.dart';

part 'search_history_model.g.dart';

/// Modèle pour l'historique de recherche
@HiveType(typeId: 1)
class SearchHistoryModel extends HiveObject {
  @HiveField(0)
  final String query;

  @HiveField(1)
  final DateTime searchedAt;

  SearchHistoryModel({
    required this.query,
    required this.searchedAt,
  });

  @override
  String toString() {
    return 'SearchHistoryModel(query: $query, searchedAt: $searchedAt)';
  }
}

/// NOTE: Après avoir créé ce fichier, exécutez :
/// flutter packages pub run build_runner build --delete-conflicting-outputs
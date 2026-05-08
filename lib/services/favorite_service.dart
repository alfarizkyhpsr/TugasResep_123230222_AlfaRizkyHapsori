import 'package:hive/hive.dart';
import '../models/recipe.dart';

class FavoriteService {
  static const String boxName = 'favorites_box';

  static Future<void> toggleFavorite(Recipe recipe) async {
    final box = Hive.box<Recipe>(boxName);
    if (box.containsKey(recipe.id)) {
      await box.delete(recipe.id);
    } else {
      await box.put(recipe.id, recipe);
    }
  }

  static bool isFavorite(String id) {
    final box = Hive.box<Recipe>(boxName);
    return box.containsKey(id);
  }

  static List<Recipe> getFavorites() {
    final box = Hive.box<Recipe>(boxName);
    return box.values.toList();
  }
}

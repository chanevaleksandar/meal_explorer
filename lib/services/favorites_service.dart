import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const _key = 'favorite_meal_ids';

  Future<Set<String>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? <String>[];
    return list.toSet();
  }

  Future<bool> isFavorite(String mealId) async {
    final ids = await getFavoriteIds();
    return ids.contains(mealId);
  }

  Future<void> toggleFavorite(String mealId) async {
    final prefs = await SharedPreferences.getInstance();
    final current = (prefs.getStringList(_key) ?? <String>[]).toSet();

    if (current.contains(mealId)) {
      current.remove(mealId);
    } else {
      current.add(mealId);
    }

    await prefs.setStringList(_key, current.toList());
  }
}

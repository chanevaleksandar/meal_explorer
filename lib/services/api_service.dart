import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class MealApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<MealCategory>> fetchCategories() async {
    final response = await http.get(Uri.parse('$_baseUrl/categories.php'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final List list = data['categories'];

    return list.map((e) => MealCategory.fromJson(e)).toList();
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final response =
    await http.get(Uri.parse('$_baseUrl/filter.php?c=$category'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load meals');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final List list = data['meals'];

    return list.map((e) => Meal.fromFilterJson(e)).toList();
  }

  Future<Meal> fetchMealDetails(String id) async {
    final response =
    await http.get(Uri.parse('$_baseUrl/lookup.php?i=$id'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load meal details');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final List list = data['meals'];

    return Meal.fromDetailJson(list.first);
  }

  Future<Meal> fetchRandomMeal() async {
    final response = await http.get(Uri.parse('$_baseUrl/random.php'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load random meal');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final List list = data['meals'];

    return Meal.fromDetailJson(list.first);
  }

  Future<List<Meal>> searchMeals(String query) async {
    final response =
    await http.get(Uri.parse('$_baseUrl/search.php?s=$query'));

    if (response.statusCode != 200) {
      throw Exception('Failed to search meals');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final List? list = data['meals'];

    if (list == null) return [];

    return list.map((e) => Meal.fromDetailJson(e)).toList();
  }
}

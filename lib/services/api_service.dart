import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe.dart';

class ApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Recipe>> fetchRecipes() async {
    // Using seafood category as default for home page
    final response = await http.get(Uri.parse('$_baseUrl/filter.php?c=Seafood'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> meals = data['meals'] ?? [];
      return meals.map((json) => Recipe.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load recipes');
    }
  }

  Future<Recipe> fetchRecipeDetail(String id) async {
    final response = await http.get(Uri.parse('$_baseUrl/lookup.php?i=$id'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> meals = data['meals'] ?? [];
      if (meals.isNotEmpty) {
        return Recipe.fromJson(meals[0]);
      } else {
        throw Exception('Recipe not found');
      }
    } else {
      throw Exception('Failed to load recipe detail');
    }
  }
}

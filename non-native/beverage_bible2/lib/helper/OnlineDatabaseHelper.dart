import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cocktail.dart';
import '../models/ingredient.dart';

class OnlineDatabaseHelper {
  static const String baseUrl = 'http://192.168.222.1:3000';  // Replace with your API base URL

  // Fetch cocktails from the online server
  Future<List<Cocktail>> getCocktails() async {
    final response = await http.get(Uri.parse('$baseUrl/cocktails'));
    if (response.statusCode == 200) {
      final List cocktailsData = json.decode(response.body);
      return cocktailsData.map((json) => Cocktail.fromMap(json)).toList();
    } else {
      throw Exception('Failed to load cocktails');
    }
  }

  Future<Cocktail> getCocktail(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/cocktails/$id'));
    if (response.statusCode == 200) {
      return Cocktail.fromMap(json.decode(response.body));
    } else {
      throw Exception('Failed to load cocktail with id: $id');
    }
  }

  Future<void> addCocktail(Cocktail cocktail) async {
    final response = await http.post(
      Uri.parse('$baseUrl/cocktails'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(cocktail.toMap()),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to add cocktail with name: ${cocktail.name}');
    }
  }

  Future<void> updateCocktail(Cocktail cocktail) async {
    final response = await http.put(
      Uri.parse('$baseUrl/cocktails/${cocktail.id}'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(cocktail.toMap()),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update cocktail with id: ${cocktail.id}');
    }

  }

  Future<void> deleteCocktail(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/cocktails/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete cocktail with id: $id');
    }
  }


  Future<List<Ingredient>> getIngredients() async {
    final response = await http.get(Uri.parse('$baseUrl/ingredients'));
    if (response.statusCode == 200) {
      final List ingredientsData = json.decode(response.body);
      return ingredientsData.map((json) => Ingredient.fromMap(json)).toList();
    } else {
      throw Exception('Failed to load ingredients');
    }
  }

  Future<List<Map<String, dynamic>>> getCocktailIngredients(int cocktailId) async {
    final response = await http.get(
        Uri.parse('$baseUrl/cocktails/ingredients/$cocktailId'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception(
          'Failed to load ingredients for cocktail with id: $cocktailId');
    }
  }

}

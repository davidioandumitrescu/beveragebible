import 'dart:async';

import 'package:flutter/material.dart';
import '../helper/DatabaseHelper.dart';
import  '../helper/OnlineDatabaseHelper.dart';
import '../models/cocktail.dart';
import '../models/ingredient.dart';
import 'package:http/http.dart' as http;

class CocktailProvider with ChangeNotifier {
  List<Cocktail> _cocktails = [];
  List<Ingredient> _ingredients = [];
  List<Map<String, dynamic>> _syncQueue = [];
  static const String baseUrl = 'http://192.168.222.1:3000';
  bool _resetLocalDb = false;



  List<Cocktail> get cocktails => _cocktails;
  List<Ingredient> get ingredients => _ingredients;

  CocktailProvider() {
    startSyncTimer();
  }


  Future<bool> isServerAvailable() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/test')).timeout(Duration(milliseconds: 500));
      return true;
    } catch (e) {
      return false;
    }
  }

  void startSyncTimer() {
    Timer.periodic(Duration(seconds: 5), (timer) async {
      if(!_resetLocalDb){
        await DatabaseHelper().resetdb(_ingredients, _cocktails);
        _resetLocalDb = true;
        print('Resetting local db');
      }
      if (await isServerAvailable()) {
        for (final item in _syncQueue) {
          final action = item['action'];
          if (action == 'add') {
            await OnlineDatabaseHelper().addCocktail(item['cocktail']);
          } else if (action == 'delete') {
            await OnlineDatabaseHelper().deleteCocktail(item['id']);
          } else if (action == 'update') {
            await OnlineDatabaseHelper().updateCocktail(item['cocktail']);
          }
          _syncQueue.remove(item);
        }
      }
    });
  }

  Future<void> loadData() async {

    if (await isServerAvailable()) {
     _ingredients = await OnlineDatabaseHelper().getIngredients();
     _cocktails = await OnlineDatabaseHelper().getCocktails();
     print(_cocktails);
    } else {
      _ingredients = await DatabaseHelper().getAllIngredients();
      _cocktails = await DatabaseHelper().getAllCocktails();
    }
    notifyListeners();
  }


  Future<void> addCocktail(Cocktail cocktail) async {
    if (await isServerAvailable()) {
      await OnlineDatabaseHelper().addCocktail(cocktail);
    } else {
      _syncQueue.add({'action': 'add', 'cocktail': cocktail});
      print('Added to sync add queue');
    }
    await DatabaseHelper().insertCocktail(cocktail);
    _cocktails.add(cocktail);
    print('Added cocktail ${cocktail.name}');
    notifyListeners();
  }

  Future<void> deleteCocktail(int id) async {
    if (await isServerAvailable()) {
      await OnlineDatabaseHelper().deleteCocktail(id);
    }
    else {
      _syncQueue.add({'action': 'delete', 'id': id});
    }
    await DatabaseHelper().deleteCocktail(id);
    _cocktails.removeWhere((cocktail) => cocktail.id == id);
    notifyListeners();
  }

  Future<void> updateCocktail(Cocktail updatedCocktail) async {
    if (await isServerAvailable()) {
      await OnlineDatabaseHelper().updateCocktail(updatedCocktail);
    } else {
      _syncQueue.add({'action': 'update', 'cocktail': updatedCocktail});
    }
    await DatabaseHelper().updateCocktail(updatedCocktail);
    final index = _cocktails.indexWhere((cocktail) => cocktail.id == updatedCocktail.id);
    _cocktails[index] = updatedCocktail;
    notifyListeners();
  }

  Future<void> fetchCocktails() async {
    if (await isServerAvailable()) {
      _cocktails = await OnlineDatabaseHelper().getCocktails();
    } else {
      _cocktails = await DatabaseHelper().getAllCocktails();
    }

    notifyListeners(); // Ensure this triggers UI updates
    print('Fetched ${_cocktails.length} cocktails');
  }


  Future<void> fetchIngredients() async {
    if( await isServerAvailable()) {
      _ingredients = await OnlineDatabaseHelper().getIngredients();
    } else {
      _ingredients = await DatabaseHelper().getAllIngredients();
    }
    notifyListeners(); // Ensure this triggers UI updates
    print('Fetched ${_ingredients.length} ingredients');
  }

}

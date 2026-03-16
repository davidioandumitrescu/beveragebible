import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path/path.dart';
import '../assets/mock_data.dart';
import '../models/cocktail.dart';
import '../models/ingredient.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initializeDb();
    return _db!;
  }

  Future<Database> initializeDb() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'cocktails.db');

    final db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Create Ingredients Table
        await db.execute('''
        CREATE TABLE ingredients(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          alcoholContent INTEGER,
          details TEXT
        )
      ''');

        // Create Cocktails Table
        await db.execute('''
        CREATE TABLE cocktails(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          instructions TEXT,
          flavors TEXT,
          suggestedSnack TEXT,
          image TEXT
        )
      ''');

        // Create Cocktail_Ingredients Mapping Table
        await db.execute('''
        CREATE TABLE cocktail_ingredients(
          cocktailId INTEGER,
          ingredientId INTEGER,
          FOREIGN KEY (cocktailId) REFERENCES cocktails (id),
          FOREIGN KEY (ingredientId) REFERENCES ingredients (id)
        )
      ''');
      },
    );

    // Load mock data only on the first run
    await loadMockDataIfNeeded(db);

    return db;
  }

  Future<void> loadMockDataIfNeeded(Database db) async {
    final prefs = await SharedPreferences.getInstance();
    final isMockDataLoaded = prefs.getBool('isMockDataLoaded') ?? false;

    if (!isMockDataLoaded) {
      // Insert Mock Data
      await insertMockData(db);

      // Set the flag to true
      await prefs.setBool('isMockDataLoaded', true);
    }
  }

  Future<void> insertMockData(Database db) async {
    // Insert Ingredients
    for (var ingredient in MockData.ingredientList) {
      await db.insert('ingredients', {
        'id': ingredient.id,
        'name': ingredient.name,
        'alcoholContent': ingredient.alcoholContent,
        'details': ingredient.details,
      });
    }

    // Insert Cocktails
    for (var cocktail in MockData.cocktailList) {
      int cocktailId = await db.insert('cocktails', {
        'id': cocktail.id,
        'name': cocktail.name,
        'instructions': cocktail.instructions,
        'flavors': cocktail.flavors.join(','),
        'suggestedSnack': cocktail.suggestedSnack,
        'image': cocktail.image,
      });

      // Insert Cocktail-Ingredient Mappings
      for (var ingredientId in cocktail.ingredientIds) {
        await db.insert('cocktail_ingredients', {
          'cocktailId': cocktailId,
          'ingredientId': ingredientId,
        });
      }
    }
  }


  Future<void> insertIngredient(Ingredient ingredient) async {
    final db = await database;
    await db.insert('ingredients', ingredient.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> insertCocktail(Cocktail cocktail) async {
    final db = await database;

    // Insert cocktail
    await db.insert('cocktails', cocktail.toMaplocal(),
        conflictAlgorithm: ConflictAlgorithm.replace);

    // Insert cocktail-ingredient mappings
    for (var ingredientId in cocktail.ingredientIds) {
      await db.insert('cocktail_ingredients', {
        'cocktailId': cocktail.id,
        'ingredientId': ingredientId,
      });
    }
  }

  Future<List<Ingredient>> getAllIngredients() async {
    final db = await database;
    final result = await db.query('ingredients');
    return result.map((json) => Ingredient.fromMap(json)).toList();
  }

  Future<List<Cocktail>> getAllCocktails() async {
    final db = await database;

    // Fetch cocktails
    final result = await db.query('cocktails');
    List<Cocktail> cocktails =
    result.map((json) => Cocktail.fromMaplocal(json)).toList();

    // Fetch ingredients for each cocktail
    for (var cocktail in cocktails) {
      final ingredientsResult = await db.rawQuery('''
        SELECT ingredients.* FROM ingredients
        JOIN cocktail_ingredients ON ingredients.id = cocktail_ingredients.ingredientId
        WHERE cocktail_ingredients.cocktailId = ?
      ''', [cocktail.id]);

      cocktail.ingredientIds =
          ingredientsResult.map((json) => Ingredient.fromMap(json).id).toList();
    }

    return cocktails;
  }

  Future<void> deleteCocktail(int id) async {
    final db = await database;
    await db.delete('cocktails', where: 'id = ?', whereArgs: [id]);
    await db.delete('cocktail_ingredients', where: 'cocktailId = ?', whereArgs: [id]);
  }

  Future<void> updateCocktail(Cocktail updatedCocktail) async {
    final db = await database;
    await db.update('cocktails', updatedCocktail.toMaplocal(), where: 'id = ?',
        whereArgs: [updatedCocktail.id]);
    await db.delete('cocktail_ingredients', where: 'cocktailId = ?',
        whereArgs: [updatedCocktail.id]);
    for (var ingredientId in updatedCocktail.ingredientIds) {
      await db.insert('cocktail_ingredients', {
        'cocktailId': updatedCocktail.id,
        'ingredientId': ingredientId,
      });
    }
  }

  Future<void> resetdb(List<Ingredient> ingredients, List<Cocktail> cocktails) async {
    final db = await database;
    await db.delete('cocktails');
    await db.delete('ingredients');
    await db.delete('cocktail_ingredients');

    for (var ingredient in ingredients) {
      await db.insert('ingredients', ingredient.toMap(),
          conflictAlgorithm: ConflictAlgorithm.replace);
    }

    for (var cocktail in cocktails) {
      int cocktailId = await db.insert('cocktails', cocktail.toMaplocal(),
          conflictAlgorithm: ConflictAlgorithm.replace);
      for (var ingredientId in cocktail.ingredientIds) {
        await db.insert('cocktail_ingredients', {
          'cocktailId': cocktailId,
          'ingredientId': ingredientId,
        });
      }
    }

  }

}

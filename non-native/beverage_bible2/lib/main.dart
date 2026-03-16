import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'helper/DatabaseHelper.dart';
import 'providers/cocktail_provider.dart';
import 'screens/cocktail_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper().database;
  final cocktailProvider = CocktailProvider();
  await cocktailProvider.fetchCocktails();
  await cocktailProvider.fetchIngredients();
  for (final i in cocktailProvider.ingredients) {
   print(i.name);
  }

  runApp(
    ChangeNotifierProvider(
      create: (context) => CocktailProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Beverage Bible',
      home: CocktailListScreen(),
    );
  }
}


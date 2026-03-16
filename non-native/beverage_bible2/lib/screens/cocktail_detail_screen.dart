import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cocktail.dart';
import '../models/ingredient.dart';
import '../providers/cocktail_provider.dart';
import 'edit_coccktail_screen.dart';

class CocktailDetailScreen extends StatelessWidget {
  final Cocktail cocktail;

  const CocktailDetailScreen({required this.cocktail});

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Confirm Deletion'),
        content: Text('Are you sure you want to delete "${cocktail.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(), // Cancel
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Provider.of<CocktailProvider>(context, listen: false)
                  .deleteCocktail(cocktail.id);
              Navigator.of(ctx).pop(); // Close dialog
              Navigator.of(context).pop(); // Go back to the list screen
            },
            child: Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CocktailProvider>(context);
    final ingredients = provider.ingredients;

    //print the ingredients of this.cocktail
    print(cocktail.ingredientIds);
    // Fetch ingredients if not already loaded
    if (ingredients.isEmpty) {
      Future.microtask(() => provider.fetchIngredients());
    }
    print(ingredients);

    return Scaffold(
      appBar: AppBar(
        title: Text(cocktail.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center, // Center-align all content
            children: [
              Center(
                child: Image.asset(
                  cocktail.image, // Assuming images are in `assets/`
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Ingredients:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 8),
              if (ingredients.isEmpty)
                Center(
                  child: CircularProgressIndicator(),
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: cocktail.ingredientIds.map((id) {
                    final ingredient = ingredients.firstWhere(
                          (ing) => ing.id == id,
                    );
                    if (ingredient == null) {
                      return Text(
                        '- Ingredient not found',
                        style: TextStyle(color: Colors.red),
                      );
                    }
                    return Text('- ${ingredient.name}');
                  }).toList(),
                ),
              SizedBox(height: 16),
              Text(
                'Instructions:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 8),
              Text(
                cocktail.instructions,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Text(
                'Suggested Snacks:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 8),
              Text(
                cocktail.suggestedSnack,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber // Edit button color
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              EditCocktailScreen(cocktail: cocktail),
                        ),
                      );
                    },
                    child: Text('Edit'),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red, // Delete button color
                    ),
                    onPressed: () => _confirmDelete(context),
                    child: Text('Delete'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cocktail_provider.dart';
import '../models/cocktail.dart';

class AddCocktailScreen extends StatefulWidget {
  @override
  _AddCocktailScreenState createState() => _AddCocktailScreenState();
}

class _AddCocktailScreenState extends State<AddCocktailScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _instructions = '';
  List<int> _selectedIngredients = [];
  List<String> _flavors = [];
  String? _snack;
  final String _image = 'lib/assets/images/placeholder_image.jpg'; // Default placeholder image

  void _saveCocktail() {
    if (_formKey.currentState!.validate()) {
      final newCocktail = Cocktail(
        id: DateTime.now().millisecondsSinceEpoch,
        name: _name,
        ingredientIds: _selectedIngredients,
        instructions: _instructions,
        flavors: _flavors,
        suggestedSnack: _snack ?? '',
        image: _image,
      );

      Provider.of<CocktailProvider>(context, listen: false).addCocktail(newCocktail);
      Navigator.pop(context);
    }
  }

  String? _validateFlavors(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter at least one flavor';
    }

    // Check if flavors contain numbers
    final flavors = value.split(',').map((flavor) => flavor.trim());
    for (var flavor in flavors) {
      if (RegExp(r'\d').hasMatch(flavor)) {
        return 'Flavors should not contain numbers';
      }
    }
    return null;
  }

  String? _validateIngredients() {
    if (_selectedIngredients.isEmpty) {
      return 'Please select at least one ingredient';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final ingredients = Provider.of<CocktailProvider>(context).ingredients;

    return Scaffold(
      appBar: AppBar(
        title: Text('Add Cocktail'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Cocktail Name
                TextFormField(
                  decoration: InputDecoration(labelText: 'Cocktail Name'),
                  validator: (value) =>
                  value!.isEmpty ? 'Please enter a name' : null,
                  onSaved: (value) => _name = value!,
                ),

                SizedBox(height: 16),

                // Ingredients Dropdown
                DropdownButtonFormField<int>(
                  hint: Text('Select Ingredient'),
                  items: ingredients
                      .map((ingredient) => DropdownMenuItem(
                    value: ingredient.id,
                    child: Text(ingredient.name),
                  ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      if (value != null && !_selectedIngredients.contains(value)) {
                        _selectedIngredients.add(value);
                      }
                    });
                  },
                ),

                // Validation message for ingredients
                if (_validateIngredients() != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      _validateIngredients()!,
                      style: TextStyle(color: Colors.red),
                    ),
                  ),

                Wrap(
                  children: _selectedIngredients.map((id) {
                    final ingredient = ingredients.firstWhere((ing) => ing.id == id);
                    return Chip(
                      label: Text(ingredient.name),
                      onDeleted: () {
                        setState(() {
                          _selectedIngredients.remove(id);
                        });
                      },
                    );
                  }).toList(),
                ),

                SizedBox(height: 16),

                // Instructions
                TextFormField(
                  decoration: InputDecoration(labelText: 'Instructions'),
                  maxLines: 3,
                  validator: (value) =>
                  value!.isEmpty ? 'Please enter instructions' : null,
                  onSaved: (value) => _instructions = value!,
                ),

                SizedBox(height: 16),

                // Suggested Snack
                TextFormField(
                  decoration: InputDecoration(labelText: 'Suggested Snack'),
                  validator: (value) =>
                  value!.isEmpty ? 'Please enter a suggested snack' : null,
                  onSaved: (value) => _snack = value,
                ),

                SizedBox(height: 16),

                // Flavors Input
                TextFormField(
                  decoration: InputDecoration(labelText: 'Flavors (comma-separated)'),
                  validator: _validateFlavors,
                  onSaved: (value) {
                    if (value != null && value.isNotEmpty) {
                      _flavors = value.split(',').map((flavor) => flavor.trim()).toList();
                    }
                  },
                ),

                SizedBox(height: 16),

                // Save Button
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Validate ingredients separately
                      if (_validateIngredients() == null) {
                        _formKey.currentState!.save();
                        _saveCocktail();
                      } else {
                        setState(() {}); // Trigger validation message for ingredients
                      }
                    }
                  },
                  child: Text('Save'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

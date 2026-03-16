import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cocktail_provider.dart';
import '../models/cocktail.dart';

class EditCocktailScreen extends StatefulWidget {
  final Cocktail cocktail;

  const EditCocktailScreen({required this.cocktail});

  @override
  _EditCocktailScreenState createState() => _EditCocktailScreenState();
}

class _EditCocktailScreenState extends State<EditCocktailScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late String _instructions;
  late List<int> _selectedIngredients;
  late List<String> _flavors;
  late String? _snack;

  @override
  void initState() {
    super.initState();
    // Pre-fill the fields with existing cocktail data
    _name = widget.cocktail.name;
    _instructions = widget.cocktail.instructions;
    _selectedIngredients = List.from(widget.cocktail.ingredientIds);
    _flavors = List.from(widget.cocktail.flavors);
    _snack = widget.cocktail.suggestedSnack;
  }

  void _saveCocktail() {
    if (_formKey.currentState!.validate()) {
      final updatedCocktail = Cocktail(
        id: widget.cocktail.id,
        name: _name,
        ingredientIds: _selectedIngredients,
        instructions: _instructions,
        flavors: _flavors,
        suggestedSnack: _snack ?? '',
        image: widget.cocktail.image, // Keep the same image
      );

      // Update cocktail in the provider
      Provider.of<CocktailProvider>(context, listen: false)
          .updateCocktail(updatedCocktail);

      // Navigate back to the cocktail list
      Navigator.popUntil(context, (route) => route.isFirst);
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
        title: Text('Edit Recipe'),
        actions: [
          TextButton(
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
            child: Text(
              'Save',
              style: TextStyle(color: Colors.brown),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Cocktail Name
                TextFormField(
                  initialValue: _name,
                  decoration: InputDecoration(labelText: 'Cocktail Name'),
                  validator: (value) =>
                  value!.isEmpty ? 'Please enter a name' : null,
                  onSaved: (value) => _name = value!,
                ),

                SizedBox(height: 16),

                // Ingredients Dropdown
                Text(
                  'Ingredients',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                DropdownButtonFormField<int>(
                  hint: Text('Select ingredient'),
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
                      deleteIcon: Icon(Icons.delete),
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
                  initialValue: _instructions,
                  decoration: InputDecoration(labelText: 'Instructions'),
                  maxLines: 3,
                  validator: (value) =>
                  value!.isEmpty ? 'Please enter instructions' : null,
                  onSaved: (value) => _instructions = value!,
                ),

                SizedBox(height: 16),

                // Suggested Snack
                TextFormField(
                  initialValue: _snack,
                  decoration: InputDecoration(labelText: 'Suggested Snacks'),
                  validator: (value) =>
                  value!.isEmpty ? 'Please enter a suggested snack' : null,
                  onSaved: (value) => _snack = value,
                ),

                SizedBox(height: 16),

                // Flavors Input
                TextFormField(
                  initialValue: _flavors.join(', '),
                  decoration: InputDecoration(labelText: 'Flavors (comma-separated)'),
                  validator: _validateFlavors,
                  onSaved: (value) {
                    if (value != null && value.isNotEmpty) {
                      _flavors = value.split(',').map((flavor) => flavor.trim()).toList();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

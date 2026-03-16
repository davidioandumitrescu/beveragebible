import '../models/cocktail.dart';
import '../models/ingredient.dart';

class MockData {
  static final List<Ingredient> ingredientList = [
    Ingredient(
      id: 0,
      name: "Water",
      alcoholContent: 0,
      details: "A clear liquid essential for life",
    ),
    Ingredient(
      id: 1,
      name: "Vodka",
      alcoholContent: 40,
      details: "A clear distilled alcoholic beverage",
    ),
    Ingredient(
      id: 2,
      name: "Gin",
      alcoholContent: 40,
      details: "A clear distilled alcoholic beverage",
    ),
    Ingredient(
      id: 3,
      name: "Rum",
      alcoholContent: 40,
      details: "A clear distilled alcoholic beverage",
    ),
    Ingredient(
      id: 4,
      name: "Tequila",
      alcoholContent: 40,
      details: "A clear distilled alcoholic beverage",
    ),
    Ingredient(
      id: 5,
      name: "Whiskey",
      alcoholContent: 40,
      details: "A clear distilled alcoholic beverage",
    ),
    Ingredient(
      id: 6,
      name: "Bourbon",
      alcoholContent: 40,
      details: "A clear distilled alcoholic beverage",
    ),
    Ingredient(
      id: 7,
      name: "Scotch",
      alcoholContent: 40,
      details: "A clear distilled alcoholic beverage",
    ),
    Ingredient(
      id: 8,
      name: "Brandy",
      alcoholContent: 40,
      details: "A clear distilled alcoholic beverage",
    ),
    Ingredient(
      id: 9,
      name: "Cognac",
      alcoholContent: 40,
      details: "A clear distilled alcoholic beverage",
    ),
    Ingredient(
      id: 10,
      name: "Mint Leaves",
      alcoholContent: 0,
      details: "Aromatic leaves used in many cocktails",
    ),
    Ingredient(
      id: 11,
      name: "Simple Syrup",
      alcoholContent: 0,
      details: "A sweet syrup made from sugar and water",
    ),
    Ingredient(
      id: 12,
      name: "Lime Juice",
      alcoholContent: 0,
      details: "Freshly squeezed lime juice",
    ),
    Ingredient(
      id: 13,
      name: "Lemon Juice",
      alcoholContent: 0,
      details: "Freshly squeezed lemon juice",
    ),
    Ingredient(
      id: 14,
      name: "Orange Juice",
      alcoholContent: 0,
      details: "Freshly squeezed orange juice",
    ),
    Ingredient(
      id: 15,
      name: "Cranberry Juice",
      alcoholContent: 0,
      details: "Sweetened cranberry juice",
    ),
    Ingredient(
      id: 16,
      name: "Ginger Beer",
      alcoholContent: 0,
      details: "A carbonated ginger beverage",
    ),
    Ingredient(
      id: 17,
      name: "Club Soda",
      alcoholContent: 0,
      details: "A carbonated water",
    ),
    Ingredient(
      id: 18,
      name: "Triple Sec",
      alcoholContent: 0,
      details: "An orange-flavored liqueur",
    ),
  ];

  static final List<Cocktail> cocktailList = [
    Cocktail(
      id: 1,
      name: "Mojito",
      ingredientIds: [1, 10, 11, 12, 17],
      instructions:
      "Muddle mint leaves and simple syrup in a glass. Add lime juice and rum. Fill glass with ice and top with club soda. Garnish with mint leaves.",
      flavors: ["Sour", "Refreshing"],
      suggestedSnack: "Tortilla chips and salsa",
      image: "lib/assets/images/mojito.jpeg",
    ),
    Cocktail(
      id: 2,
      name: "Margarita",
      ingredientIds: [4, 10, 11, 12, 17],
      instructions:
      "Rub the rim of the glass with a lime wedge and dip in salt. Shake all ingredients with ice and strain into the glass.",
      flavors: ["Sour", "Refreshing"],
      suggestedSnack: "Tortilla chips and salsa",
      image: "lib/assets/images/margarita.jpg",
    ),
    Cocktail(
      id: 3,
      name: "Cosmopolitan",
      ingredientIds: [1, 11, 12, 13, 15],
      instructions: "Shake all ingredients with ice and strain into a chilled glass.",
      flavors: ["Sour", "Refreshing"],
      suggestedSnack: "Tortilla chips and salsa",
      image: "lib/assets/images/cosmopolitan.jpg",
    ),
    Cocktail(
      id: 4,
      name: "Old Fashioned",
      ingredientIds: [5, 11, 18],
      instructions: "Muddle sugar and bitters in a glass. Add whiskey and ice. Stir until chilled.",
      flavors: ["Bitter", "Strong"],
      suggestedSnack: "Tortilla chips and salsa",
      image: "lib/assets/images/old_fashioned.jpg",
    ),
    Cocktail(
      id: 5,
      name: "Mai Tai",
      ingredientIds: [3, 4, 11, 12, 13],
      instructions: "Shake all ingredients with ice and strain into a glass.",
      flavors: ["Sour", "Refreshing"],
      suggestedSnack: "Tortilla chips and salsa",
      image: "lib/assets/images/mai_tai.jpg",
    ),
    Cocktail(
      id: 6,
      name: "Martini",
      ingredientIds: [2, 11, 18],
      instructions: "Stir all ingredients with ice and strain into a glass.",
      flavors: ["Strong", "Refreshing"],
      suggestedSnack: "Tortilla chips and salsa",
      image: "lib/assets/images/martini.jpg",
    ),
    Cocktail(
      id: 7,
      name: "Whiskey Sour",
      ingredientIds: [5, 11, 12],
      instructions: "Shake all ingredients with ice and strain into a glass.",
      flavors: ["Sour", "Strong"],
      suggestedSnack: "Tortilla chips and salsa",
      image: "lib/assets/images/whiskey_sour.jpg",
    ),
  ];
}

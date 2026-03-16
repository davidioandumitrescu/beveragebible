class Cocktail {
  int id;
  String name;
  List<int> ingredientIds;
  String instructions;
  List<String> flavors;
  String suggestedSnack;
  String image;

  Cocktail({
    required this.id,
    required this.name,
    required this.ingredientIds,
    required this.instructions,
    required this.flavors,
    required this.suggestedSnack,
    required this.image,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'ingredientIds': ingredientIds,
      'instructions': instructions,
      'flavors': flavors.join(','),
      'suggestedSnack': suggestedSnack,
      'image': image,
    };
  }

  Map<String,dynamic> toMaplocal(){
    return {
      'id': id,
      'name': name,
      'instructions': instructions,
      'flavors': flavors.join(','),
      'suggestedSnack': suggestedSnack,
      'image': image,
    };
  }

  static Cocktail fromMap(Map<String, dynamic> map) {
    return Cocktail(
      id: map['id'],
      name: map['name'],
      ingredientIds: List<int>.from(map['ingredientIds']), // Populate separately from cocktail_ingredients table
      instructions: map['instructions'],
      flavors: (map['flavors'] as String).split(','),
      suggestedSnack: map['suggestedSnack'],
      image: map['image'],
    );
  }

  static Cocktail fromMaplocal(Map<String, dynamic> map) {
    return Cocktail(
      id: map['id'],
      name: map['name'],
      ingredientIds: [],
      instructions: map['instructions'],
      flavors: (map['flavors'] as String).split(','),
      suggestedSnack: map['suggestedSnack'],
      image: map['image'],
    );
  }
}

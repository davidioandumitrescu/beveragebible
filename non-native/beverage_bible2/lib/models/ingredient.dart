class Ingredient {
  int id;
  String name;
  int alcoholContent;
  String details;

  Ingredient({
    required this.id,
    required this.name,
    required this.alcoholContent,
    required this.details,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'alcoholContent': alcoholContent,
      'details': details,
    };
  }

  static Ingredient fromMap(Map<String, dynamic> map) {
    return Ingredient(
      id: map['id'],
      name: map['name'],
      alcoholContent: map['alcoholContent'],
      details: map['details'],
    );
  }
}

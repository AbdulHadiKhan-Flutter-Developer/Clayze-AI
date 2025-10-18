class FoodItem {
  final String name;
  final String quantity;
  final int calories;
  final int protein;
  final int carbs;
  final int fats;

  FoodItem({
    required this.name,
    required this.quantity,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
  });

  // Convert object -> Map
  Map<String, dynamic> toJson() => {
    "name": name,
    "quantity": quantity,
    "calories": calories,
    "protein": protein,
    "carbs": carbs,
    "fats": fats,
  };

  // Convert Map -> object
  factory FoodItem.fromJson(Map<String, dynamic> json) => FoodItem(
    name: json["name"],
    quantity: json["quantity"],
    calories: json["calories"],
    protein: json["protein"],
    carbs: json["carbs"],
    fats: json["fats"],
  );
}

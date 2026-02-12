class FoodModel {
  final String foodName;
  final List<Ingredients> ingredients;

  FoodModel({required this.foodName, required this.ingredients});
}

class Ingredients {
  final String ingredientName;
  final String image;

  Ingredients({required this.ingredientName, required this.image});
}

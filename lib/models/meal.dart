class Meal {
  final String id;
  final String name;
  final String thumbnailUrl;
  final String? instructions;
  final String? youtubeUrl;
  final String? category;
  final Map<String, String> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.thumbnailUrl,
    this.instructions,
    this.youtubeUrl,
    this.category,
    required this.ingredients,
  });


  factory Meal.fromFilterJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'],
      name: json['strMeal'],
      thumbnailUrl: json['strMealThumb'],
      instructions: null,
      youtubeUrl: null,
      category: null,
      ingredients: const {},
    );
  }


  factory Meal.fromDetailJson(Map<String, dynamic> json) {
    final Map<String, String> ingredients = {};

    for (var i = 1; i <= 20; i++) {
      final ing = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ing != null &&
          ing.toString().trim().isNotEmpty &&
          measure != null &&
          measure.toString().trim().isNotEmpty) {
        ingredients[ing.toString()] = measure.toString();
      }
    }

    return Meal(
      id: json['idMeal'],
      name: json['strMeal'],
      thumbnailUrl: json['strMealThumb'],
      instructions: json['strInstructions'],
      youtubeUrl: json['strYoutube'],
      category: json['strCategory'],
      ingredients: ingredients,
    );
  }
}

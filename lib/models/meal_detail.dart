class Ingredient {
  final String name;
  final String measure;

  const Ingredient({required this.name, required this.measure});
}

class MealDetail {
  final String id;
  final String name;
  final String thumbnail;
  final String category;
  final String area;
  final String instructions;
  final List<Ingredient> ingredients;
  final String? youtubeUrl;

  const MealDetail({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.category,
    required this.area,
    required this.instructions,
    required this.ingredients,
    this.youtubeUrl,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    String text(String key) => (json[key] as String? ?? '').trim();

    // The API returns ingredients as strIngredient1..20 and strMeasure1..20.
    final ingredients = <Ingredient>[];
    for (var i = 1; i <= 20; i++) {
      final name = text('strIngredient$i');
      if (name.isNotEmpty) {
        ingredients.add(Ingredient(name: name, measure: text('strMeasure$i')));
      }
    }

    // Newer recipes have only a country, without an area.
    final area = text('strArea');
    final youtubeUrl = text('strYoutube');

    return MealDetail(
      id: json['idMeal'] as String,
      name: text('strMeal'),
      thumbnail: text('strMealThumb'),
      category: text('strCategory'),
      area: area.isEmpty ? text('strCountry') : area,
      instructions: text('strInstructions').replaceAll('\r\n', '\n'),
      ingredients: ingredients,
      youtubeUrl: youtubeUrl.isEmpty ? null : youtubeUrl,
    );
  }
}

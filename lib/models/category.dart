class MealCategory {
  final String id;
  final String name;
  final String thumbnail;
  final String description;

  const MealCategory({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.description,
  });

  factory MealCategory.fromJson(Map<String, dynamic> json) {
    final description = json['strCategoryDescription'] as String? ?? '';

    return MealCategory(
      id: json['idCategory'] as String,
      name: json['strCategory'] as String,
      thumbnail: json['strCategoryThumb'] as String? ?? '',
      // The API text contains footnote marks such as "[1]".
      description: description.replaceAll(RegExp(r'\[\d+\]'), '').trim(),
    );
  }
}

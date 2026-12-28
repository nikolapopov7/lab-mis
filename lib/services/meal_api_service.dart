import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal_detail.dart';
import '../models/meal_summary.dart';

class MealApiException implements Exception {
  final String message;

  const MealApiException(this.message);

  @override
  String toString() => message;
}

class MealApiService {
  static const String _host = 'www.themealdb.com';
  static const String _basePath = '/api/json/v1/1';
  static const Duration _timeout = Duration(seconds: 15);

  const MealApiService();

  Future<List<MealCategory>> fetchCategories() async {
    final items = await _getList('categories.php', key: 'categories');
    return items.map(MealCategory.fromJson).toList();
  }

  Future<List<MealSummary>> fetchMealsByCategory(String category) async {
    final items = await _getList('filter.php', params: {'c': category});
    return items.map(MealSummary.fromJson).toList();
  }

  /// Searches meals by name and keeps only those from [category].
  ///
  /// The API searches all categories and returns at most 25 meals.
  Future<List<MealSummary>> searchMeals(String query, String category) async {
    final items = await _getList('search.php', params: {'s': query});
    return items
        .where((item) => item['strCategory'] == category)
        .map(MealSummary.fromJson)
        .toList();
  }

  Future<MealDetail> fetchMealById(String id) async {
    return _firstMeal(await _getList('lookup.php', params: {'i': id}));
  }

  Future<MealDetail> fetchRandomMeal() async {
    return _firstMeal(await _getList('random.php'));
  }

  MealDetail _firstMeal(List<Map<String, dynamic>> items) {
    if (items.isEmpty) {
      throw const MealApiException('Recipe not found.');
    }
    return MealDetail.fromJson(items.first);
  }

  Future<List<Map<String, dynamic>>> _getList(
    String endpoint, {
    String key = 'meals',
    Map<String, String>? params,
  }) async {
    final uri = Uri.https(_host, '$_basePath/$endpoint', params);

    final http.Response response;
    try {
      response = await http.get(uri).timeout(_timeout);
    } on Exception {
      throw const MealApiException(
        'Could not reach the server. Check your internet connection.',
      );
    }

    if (response.statusCode != 200) {
      throw MealApiException('Server error (${response.statusCode}).');
    }

    try {
      final body = jsonDecode(utf8.decode(response.bodyBytes));
      // The API returns null instead of an empty list when nothing matches.
      final items = (body as Map<String, dynamic>)[key] as List<dynamic>?;
      return (items ?? []).cast<Map<String, dynamic>>();
    } on FormatException {
      throw const MealApiException('The server sent an unexpected response.');
    }
  }
}

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/meal_summary.dart';
import '../services/meal_api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/meal_card.dart';
import '../widgets/search_field.dart';
import '../widgets/status_message.dart';
import 'meal_detail_screen.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  static const Duration _searchDelay = Duration(milliseconds: 400);

  final MealApiService _api = const MealApiService();

  /// All meals in the category.
  List<MealSummary> _allMeals = [];

  /// The meals on screen: all of them, or the search results.
  List<MealSummary> _visibleMeals = [];

  Timer? _searchTimer;
  String _query = '';
  bool _isLoading = true;
  bool _isSearching = false;
  String? _loadError;
  String? _searchError;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  @override
  void dispose() {
    _searchTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadMeals() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });

    try {
      final meals = await _api.fetchMealsByCategory(widget.category);
      if (!mounted) return;
      setState(() {
        _allMeals = meals;
        _visibleMeals = meals;
        _isLoading = false;
      });
    } on MealApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _loadError = e.message;
        _isLoading = false;
      });
    }
  }

  void _onQueryChanged(String value) {
    final query = value.trim();
    if (query == _query) return;

    _searchTimer?.cancel();
    setState(() {
      _query = query;
      _searchError = null;
      _isSearching = query.isNotEmpty;
      if (query.isEmpty) _visibleMeals = _allMeals;
    });

    if (query.isNotEmpty) {
      _searchTimer = Timer(_searchDelay, _search);
    }
  }

  Future<void> _search() async {
    final query = _query;
    setState(() {
      _isSearching = true;
      _searchError = null;
    });

    try {
      final found = await _api.searchMeals(query, widget.category);
      // Ignore the reply if the user has typed something else since.
      if (!mounted || query != _query) return;
      setState(() {
        _visibleMeals = _mergeWithLocalMatches(found, query);
        _isSearching = false;
      });
    } on MealApiException catch (e) {
      if (!mounted || query != _query) return;
      setState(() {
        _searchError = e.message;
        _isSearching = false;
      });
    }
  }

  /// The API returns at most 25 meals from all categories, so matches from the
  /// already loaded category list are added to its results.
  List<MealSummary> _mergeWithLocalMatches(
    List<MealSummary> found,
    String query,
  ) {
    final foundIds = found.map((meal) => meal.id).toSet();
    final localMatches = _allMeals.where(
      (meal) =>
          !foundIds.contains(meal.id) &&
          meal.name.toLowerCase().contains(query.toLowerCase()),
    );
    return [...found, ...localMatches];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(titleSpacing: 4, title: Text(widget.category)),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_loadError != null) {
      return StatusMessage(
        icon: Icons.cloud_off_rounded,
        message: _loadError!,
        onRetry: _loadMeals,
      );
    }

    return Column(
      children: [
        SearchField(
          hintText: 'Search in ${widget.category}',
          onChanged: _onQueryChanged,
        ),
        Expanded(child: _buildResults()),
      ],
    );
  }

  Widget _buildResults() {
    if (_isSearching) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_searchError != null) {
      return StatusMessage(
        icon: Icons.cloud_off_rounded,
        message: _searchError!,
        onRetry: _search,
      );
    }
    if (_visibleMeals.isEmpty) {
      return const StatusMessage(
        icon: Icons.search_off_rounded,
        message: 'No meals found.',
      );
    }

    return GridView.builder(
      padding: EdgeInsets.fromLTRB(
        AppTheme.pagePadding,
        4,
        AppTheme.pagePadding,
        AppTheme.pagePadding + MediaQuery.paddingOf(context).bottom,
      ),
      // Two columns on phones, more in landscape and on tablets.
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 240,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.78,
      ),
      itemCount: _visibleMeals.length,
      itemBuilder: (context, index) {
        final meal = _visibleMeals[index];
        return MealCard(
          key: ValueKey(meal.id),
          meal: meal,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MealDetailScreen(mealId: meal.id),
            ),
          ),
        );
      },
    );
  }
}

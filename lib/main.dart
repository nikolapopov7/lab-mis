import 'package:material_ui/material_ui.dart';

import 'screens/categories_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const RecipesApp());
}

class RecipesApp extends StatelessWidget {
  const RecipesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipes',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const CategoriesScreen(),
    );
  }
}

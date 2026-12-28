import 'package:material_ui/material_ui.dart';

/// Colors, fonts and component styles used across the app.
abstract final class AppTheme {
  static const Color _herb = Color(0xFF1F5B3A);
  static const Color _yolk = Color(0xFFFFCB45);
  static const Color _ink = Color(0xFF14261C);
  static const Color _mutedInk = Color(0xFF55655B);
  static const Color _background = Color(0xFFF1F5EF);
  static const Color _tint = Color(0xFFE1EBDD);
  static const Color _hairline = Color(0xFFD8E1D5);

  static const String _headingFont = 'BricolageGrotesque';
  static const String _bodyFont = 'Figtree';

  static const double cardRadius = 20;

  /// Space between the screen edge and the content.
  static const double pagePadding = 16;

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _herb,
      primary: _herb,
      onPrimary: Colors.white,
      secondary: _yolk,
      onSecondary: _ink,
      surface: _background,
      onSurface: _ink,
      onSurfaceVariant: _mutedInk,
      surfaceContainerLowest: Colors.white,
      surfaceContainerHighest: _tint,
      outlineVariant: _hairline,
    );

    final base = ThemeData(colorScheme: colorScheme, fontFamily: _bodyFont);
    final textTheme = _textTheme(base.textTheme);

    OutlineInputBorder inputBorder(Color color, double width) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(28),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return base.copyWith(
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.headlineMedium,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerLowest,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: colorScheme.surfaceContainerLowest,
        hintStyle: textTheme.bodyLarge?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        prefixIconColor: colorScheme.primary,
        suffixIconColor: colorScheme.onSurfaceVariant,
        border: inputBorder(colorScheme.outlineVariant, 1),
        enabledBorder: inputBorder(colorScheme.outlineVariant, 1),
        focusedBorder: inputBorder(colorScheme.primary, 2),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          textStyle: textTheme.titleMedium,
          shape: const StadiumBorder(),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surfaceContainerHighest,
        labelStyle: textTheme.labelLarge?.copyWith(
          color: colorScheme.onSurface,
        ),
        iconTheme: IconThemeData(color: colorScheme.primary, size: 18),
        side: BorderSide.none,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      ),
      dividerTheme: DividerThemeData(color: colorScheme.outlineVariant),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colorScheme.primary,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colorScheme.onSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  static TextTheme _textTheme(TextTheme base) {
    TextStyle? heading(TextStyle? style, double size, FontWeight weight) {
      return style?.copyWith(
        fontFamily: _headingFont,
        fontSize: size,
        fontWeight: weight,
        height: 1.15,
        letterSpacing: -0.01 * size,
        color: _ink,
      );
    }

    TextStyle? body(
      TextStyle? style,
      double size,
      double height, [
      FontWeight weight = FontWeight.w400,
    ]) {
      return style?.copyWith(
        fontSize: size,
        fontWeight: weight,
        height: height,
        letterSpacing: 0,
        color: _ink,
      );
    }

    return base.copyWith(
      headlineLarge: heading(base.headlineLarge, 32, FontWeight.w800),
      headlineMedium: heading(base.headlineMedium, 26, FontWeight.w800),
      titleLarge: heading(base.titleLarge, 22, FontWeight.w700),
      titleMedium: body(base.titleMedium, 16, 1.25, FontWeight.w600),
      titleSmall: body(base.titleSmall, 15, 1.25, FontWeight.w600),
      labelLarge: body(base.labelLarge, 14, 1.25, FontWeight.w600),
      bodyLarge: body(base.bodyLarge, 16, 1.4),
      bodyMedium: body(base.bodyMedium, 14, 1.4),
    );
  }
}

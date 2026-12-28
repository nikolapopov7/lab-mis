import 'package:material_ui/material_ui.dart';

/// Network image with placeholders while loading and when loading fails.
class NetworkPhoto extends StatelessWidget {
  final String url;
  final BoxFit fit;

  const NetworkPhoto({super.key, required this.url, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Image.network(
      url,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      excludeFromSemantics: true,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return ColoredBox(
          color: colorScheme.surfaceContainerHighest,
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        );
      },
      errorBuilder: (context, error, stackTrace) => ColoredBox(
        color: colorScheme.surfaceContainerHighest,
        child: Center(
          child: Icon(
            Icons.restaurant_rounded,
            color: colorScheme.primary,
            size: 32,
          ),
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../models/meal_summary.dart';
import 'network_photo.dart';

class MealCard extends StatelessWidget {
  final MealSummary meal;
  final VoidCallback onTap;

  const MealCard({super.key, required this.meal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleSmall!;
    final lineHeight =
        MediaQuery.textScalerOf(context).scale(titleStyle.fontSize!) *
        titleStyle.height!;

    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: NetworkPhoto(url: meal.thumbnail)),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              // Always two lines tall, so photos in a row have equal height.
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: lineHeight * 2),
                child: Text(
                  meal.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: titleStyle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

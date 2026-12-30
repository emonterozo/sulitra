import 'package:material_ui/material_ui.dart';

import '../data/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';

class PointsPill extends StatelessWidget {
  const PointsPill({
    super.key,
    this.background = AppColors.white,
    this.foreground = AppColors.deepTeal,
    this.showUnit = false,
  });

  final Color background;
  final Color foreground;
  final bool showUnit;

  @override
  Widget build(BuildContext context) {
    final points = AppStateScope.of(context).points;

    return Semantics(
      label: '$points points',
      excludeSemantics: true,
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(14)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const PointsCoin(),
            const SizedBox(width: 8),
            Text(
              showUnit ? '$points points' : '$points',
              style: AppText.bodyBold.copyWith(color: foreground),
            ),
          ],
        ),
      ),
    );
  }
}

class PointsCoin extends StatelessWidget {
  const PointsCoin({super.key, this.size = 14});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
    );
  }
}

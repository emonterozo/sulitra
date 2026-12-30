import 'package:material_ui/material_ui.dart';

import '../data/sample_data.dart';
import '../theme/app_colors.dart';
import 'app_art.dart';

class BonusJar extends StatelessWidget {
  const BonusJar({
    super.key,
    required this.count,
    this.width = 28,
    this.color = AppColors.deepTeal,
  });

  final int count;
  final double width;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final scale = width / 28;
    final fill = 15 * count / SampleData.bonusWordsPerHint;

    return SizedBox(
      width: width,
      height: 30 * scale,
      child: Stack(
        children: [
          ColorFiltered(
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            child: AppArt('icons/bonus_jar', width: width, height: 30 * scale),
          ),
          if (count > 0)
            Positioned(
              left: 5 * scale,
              bottom: 4 * scale,
              width: 18 * scale,
              height: fill * scale,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.gold,
                  borderRadius: BorderRadius.circular(2 * scale),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

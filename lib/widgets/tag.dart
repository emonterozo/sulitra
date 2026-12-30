import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';

class Tag extends StatelessWidget {
  const Tag(
    this.label, {
    super.key,
    this.color = AppColors.gold,
    this.fontSize = 15,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
    this.radius = 9,
  });

  const Tag.points(
    int points, {
    super.key,
    this.color = AppColors.gold,
    this.fontSize = 15,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    this.radius = 10,
  }) : label = '$points pts';

  final String label;
  final Color color;
  final double fontSize;
  final EdgeInsets padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(radius)),
      child: Text(label, style: AppText.smallBold.copyWith(fontSize: fontSize)),
    );
  }
}

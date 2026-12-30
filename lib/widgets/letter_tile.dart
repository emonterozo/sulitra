import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';

class LetterTile extends StatelessWidget {
  const LetterTile(
    this.letter, {
    super.key,
    this.size = 44,
    this.fontSize = 25,
    this.radius = 12,
    this.color = AppColors.gold,
    this.foreground = AppColors.deepTeal,
    this.borderColor,
  });

  final String letter;
  final double size;
  final double fontSize;
  final double radius;
  final Color color;
  final Color foreground;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: borderColor == null ? null : Border.all(color: borderColor!, width: 3),
      ),
      child: Text(
        letter,
        textScaler: TextScaler.noScaling,
        style: AppText.section.copyWith(fontSize: fontSize, height: 1, color: foreground),
      ),
    );
  }
}

class LetterTileWord extends StatelessWidget {
  const LetterTileWord(
    this.word, {
    super.key,
    this.size = 44,
    this.fontSize = 25,
    this.radius = 12,
    this.gap = 6,
  });

  final String word;
  final double size;
  final double fontSize;
  final double radius;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: word,
      excludeSemantics: true,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: gap,
          children: [
            for (final letter in word.split(''))
              LetterTile(letter, size: size, fontSize: fontSize, radius: radius),
          ],
        ),
      ),
    );
  }
}

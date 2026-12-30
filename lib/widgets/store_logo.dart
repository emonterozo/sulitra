import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'letter_tile.dart';

class StoreLogo extends StatelessWidget {
  const StoreLogo(this.letter, {super.key, this.size = 60});

  final String letter;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: LetterTile(
        letter,
        size: size,
        fontSize: size / 2,
        radius: size * 0.27,
        color: AppColors.deepTeal,
        foreground: AppColors.gold,
      ),
    );
  }
}

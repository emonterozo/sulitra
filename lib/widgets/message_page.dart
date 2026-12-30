import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_art.dart';
import 'app_button.dart';
import 'app_page.dart';
import 'letter_tile.dart';

class MessagePage extends StatelessWidget {
  const MessagePage({
    super.key,
    required this.title,
    required this.message,
    required this.buttonLabel,
    required this.onPressed,
    this.art,
    this.word,
    this.background = AppColors.white,
    this.artWidth = 350,
    this.topGap = 0,
  });

  final String title;
  final String message;
  final String buttonLabel;
  final VoidCallback onPressed;
  final String? art;
  final String? word;
  final Color background;
  final double artWidth;
  final double topGap;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      showBack: false,
      background: background,
      bottom: AppButton(label: buttonLabel, onPressed: onPressed),
      children: [
        SizedBox(height: topGap),
        if (art != null) Center(child: AppArt(art!, width: artWidth)),
        if (word != null) ...[const SizedBox(height: 18), Center(child: LetterTileWord(word!))],
        const SizedBox(height: 22),
        Text(title, textAlign: TextAlign.center, style: AppText.pageTitle),
        const SizedBox(height: 8),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 310),
            child: Text(message, textAlign: TextAlign.center, style: AppText.body),
          ),
        ),
      ],
    );
  }
}

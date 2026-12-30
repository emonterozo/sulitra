import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/letter_tile.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const bool _hasPendingReward = false;
  static const int _points = 50;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      showBack: false,
      background: AppColors.deepTeal,
      bottomPadding: 16,
      bottom: Column(
        children: [
          AppButton(
            label: _hasPendingReward ? 'Get my reward' : 'Go to my account',
            style: AppButtonStyle.light,
            height: 56,
            fontSize: 19,
            onPressed: () {},
          ),
          const SizedBox(height: 8),
          AppButton(
            label: 'Keep playing',
            style: AppButtonStyle.text,
            foreground: AppColors.white,
            height: 52,
            onPressed: () {},
          ),
        ],
      ),
      children: [
        const SizedBox(height: 60),
        const Center(child: AppArt('art/ok_hand_light', width: 150, height: 150)),
        const SizedBox(height: 22),
        Text(
          "Sulit! You're in",
          textAlign: TextAlign.center,
          style: AppText.hero.copyWith(color: AppColors.white),
        ),
        const SizedBox(height: 8),
        Text(
          "Here's a welcome gift from us.",
          textAlign: TextAlign.center,
          style: AppText.body.copyWith(fontSize: 18, color: AppColors.softGreen),
        ),
        const SizedBox(height: 34),
        Center(child: LetterTileWord('+$_points', size: 78, fontSize: 44, radius: 21, gap: 10)),
        const SizedBox(height: 18),
        Text(
          'Points added to your account',
          textAlign: TextAlign.center,
          style: AppText.section.copyWith(fontWeight: FontWeight.w700, color: AppColors.white),
        ),
      ],
    );
  }
}

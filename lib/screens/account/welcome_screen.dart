import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../data/sample_data.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/letter_tile.dart';
import '../play/puzzle_screen.dart';
import '../rewards/claim_flow.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hasPendingClaim = AppStateScope.of(context).pendingClaim != null;

    return AppPage(
      showBack: false,
      background: AppColors.deepTeal,
      bottomPadding: 16,
      bottom: Column(
        children: [
          AppButton(
            label: hasPendingClaim ? 'Get my reward' : 'Go to my account',
            style: AppButtonStyle.light,
            height: 56,
            fontSize: 19,
            onPressed: () {
              if (!ClaimFlow.resume(context)) goToTab(context, AppTab.account);
            },
          ),
          const SizedBox(height: 8),
          AppButton(
            label: 'Keep playing',
            style: AppButtonStyle.text,
            foreground: AppColors.white,
            height: 52,
            onPressed: () async {
              AppStateScope.read(context).takePendingClaim();
              goToTab(context, AppTab.play);
              await openPage<void>(context, const PuzzleScreen());
            },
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
        const Center(
          child: LetterTileWord(
            '+${SampleData.welcomePoints}',
            size: 78,
            fontSize: 44,
            radius: 21,
            gap: 10,
          ),
        ),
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

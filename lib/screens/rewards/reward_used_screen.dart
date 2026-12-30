import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/letter_tile.dart';

class RewardUsedScreen extends StatelessWidget {
  const RewardUsedScreen({super.key});

  static const String _rewardName = 'Three free pandesal';
  static const String _storeName = 'Kanto Bakery';

  @override
  Widget build(BuildContext context) {
    return AppPage(
      showBack: false,
      background: AppColors.deepTeal,
      bottomPadding: 16,
      bottom: Column(
        children: [
          AppButton(label: 'Play for more points', style: AppButtonStyle.light, onPressed: () {}),
          const SizedBox(height: 6),
          AppButton(
            label: 'See my rewards',
            style: AppButtonStyle.text,
            foreground: AppColors.white,
            height: 46,
            fontSize: 17,
            onPressed: () {},
          ),
        ],
      ),
      children: [
        const SizedBox(height: 40),
        const Center(child: AppArt('art/reward_claimed_gift', width: 350, height: 260)),
        const SizedBox(height: 20),
        const Center(child: LetterTileWord('SALAMAT')),
        const SizedBox(height: 20),
        Text(
          'Enjoy your reward!',
          textAlign: TextAlign.center,
          style: AppText.pageTitle.copyWith(fontSize: 32, height: 1.15, color: AppColors.white),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(color: AppColors.teal, borderRadius: BorderRadius.circular(20)),
          child: Column(
            children: [
              Text(
                _rewardName,
                textAlign: TextAlign.center,
                style: AppText.section.copyWith(color: AppColors.white),
              ),
              const SizedBox(height: 2),
              Text(
                _storeName,
                textAlign: TextAlign.center,
                style: AppText.body.copyWith(color: AppColors.white),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

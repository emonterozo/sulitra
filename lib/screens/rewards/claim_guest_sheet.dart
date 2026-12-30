import 'package:material_ui/material_ui.dart';

import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_sheet.dart';
import '../../widgets/reward_summary_card.dart';

class ClaimGuestSheet extends StatelessWidget {
  const ClaimGuestSheet({super.key});

  static const String _rewardName = 'Free brewed coffee';
  static const String _storeName = 'Kanto Bakery';

  @override
  Widget build(BuildContext context) {
    return AppSheet(
      title: 'Sign up to claim this',
      children: [
        const SizedBox(height: 18),
        RewardSummaryCard(rewardName: _rewardName, detail: '$_storeName, free promo'),
        const SizedBox(height: 16),
        const Text(
          'Create a free account to get this free item. '
          "We'll bring you right back here.",
          style: AppText.body,
        ),
        const SizedBox(height: 20),
        AppButton(label: 'Sign up', onPressed: () {}),
        const SizedBox(height: 10),
        AppButton(label: 'Log in', style: AppButtonStyle.outline, onPressed: () {}),
        const SizedBox(height: 4),
        AppButton(
          label: 'Not now',
          style: AppButtonStyle.text,
          height: 46,
          fontSize: 17,
          onPressed: () => closeSheet(context),
        ),
      ],
    );
  }
}

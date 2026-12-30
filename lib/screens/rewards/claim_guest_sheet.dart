import 'package:material_ui/material_ui.dart';

import '../../data/models.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_sheet.dart';
import '../../widgets/reward_summary_card.dart';

enum GuestChoice { signUp, logIn }

class ClaimGuestSheet extends StatelessWidget {
  const ClaimGuestSheet({super.key, required this.store, required this.reward});

  final Store store;
  final Reward reward;

  @override
  Widget build(BuildContext context) {
    return AppSheet(
      title: 'Sign up to claim this',
      children: [
        const SizedBox(height: 18),
        RewardSummaryCard(rewardName: reward.name, detail: '${store.name}, free promo'),
        const SizedBox(height: 16),
        const Text(
          'Create a free account to get this free item. '
          "We'll bring you right back here.",
          style: AppText.body,
        ),
        const SizedBox(height: 20),
        AppButton(label: 'Sign up', onPressed: () => Navigator.of(context).pop(GuestChoice.signUp)),
        const SizedBox(height: 10),
        AppButton(
          label: 'Log in',
          style: AppButtonStyle.outline,
          onPressed: () => Navigator.of(context).pop(GuestChoice.logIn),
        ),
        const SizedBox(height: 4),
        AppButton(
          label: 'Not now',
          style: AppButtonStyle.text,
          height: 46,
          fontSize: 17,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}

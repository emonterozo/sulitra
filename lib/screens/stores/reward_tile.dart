import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';

class RewardTile extends StatelessWidget {
  const RewardTile({super.key, required this.store, required this.reward, required this.onRedeem});

  final Store store;
  final Reward reward;
  final VoidCallback onRedeem;

  String _stockMessage(AppState state, RewardAvailability availability) {
    return switch (availability) {
      RewardAvailability.claimed =>
        'Get it again on ${monthAndDay(state.nextClaimDate(store, reward)!)}',
      RewardAvailability.noneLeft => 'None left this month',
      _ => '${state.stockLeft(store, reward)} left this month',
    };
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final availability = state.availabilityOf(store, reward);
    final isGuest = !state.isLoggedIn;
    final canRedeem = availability == RewardAvailability.ready;
    final condition = reward.condition;

    return Container(
      constraints: const BoxConstraints(minHeight: 80),
      padding: const EdgeInsets.fromLTRB(16, 9, 10, 9),
      decoration: BoxDecoration(
        color: canRedeem || isGuest ? AppColors.warmCream : AppColors.mutedCard,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(reward.name, style: AppText.bodyBold.copyWith(height: 1.3)),
                Text('${formatNumber(reward.points)} points', style: AppText.small),
                if (condition != null) Text(condition, style: AppText.small),
                Text(
                  _stockMessage(state, availability),
                  style: AppText.small.copyWith(color: AppColors.greyText),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          switch (availability) {
            RewardAvailability.ready => AppButton(
              label: 'Redeem',
              height: 44,
              fontSize: 16,
              radius: 13,
              isExpanded: false,
              onPressed: onRedeem,
            ),
            RewardAvailability.notEnoughPoints when isGuest => const SizedBox.shrink(),
            RewardAvailability.notEnoughPoints => _StatusLabel(
              '${formatNumber(reward.points - state.points)} to go',
            ),
            RewardAvailability.claimed => const _StatusLabel('Claimed'),
            RewardAvailability.noneLeft => const SizedBox.shrink(),
          },
        ],
      ),
    );
  }
}

class _StatusLabel extends StatelessWidget {
  const _StatusLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: Text(label, style: AppText.smallBold),
    );
  }
}

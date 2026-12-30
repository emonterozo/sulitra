import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/segmented_tabs.dart';
import 'reward_qr_screen.dart';

class MyRewardsScreen extends StatefulWidget {
  const MyRewardsScreen({super.key});

  @override
  State<MyRewardsScreen> createState() => _MyRewardsScreenState();
}

class _MyRewardsScreenState extends State<MyRewardsScreen> {
  RewardStatus _status = RewardStatus.ready;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final rewards = state.rewardsWith(_status);

    return AppPage(
      title: 'My rewards',
      titleGap: 18,
      background: AppColors.warmCream,
      children: [
        if (state.claimedRewards.isEmpty) ...[
          const SizedBox(height: 20),
          const _NoRewardsCard(),
        ] else ...[
          const SizedBox(height: 16),
          SegmentedTabs(
            labels: [for (final status in RewardStatus.values) status.label],
            selected: _status.index,
            onSelected: (index) {
              setState(() => _status = RewardStatus.values[index]);
            },
          ),
          const SizedBox(height: 16),
          if (rewards.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Text(
                'No ${_status.label.toLowerCase()} rewards',
                textAlign: TextAlign.center,
                style: AppText.body,
              ),
            ),
          Column(
            spacing: 12,
            children: [for (final reward in rewards) _ClaimedRewardCard(claimed: reward)],
          ),
          const SizedBox(height: 16),
          AppButton(
            label: 'Find more rewards',
            style: AppButtonStyle.outline,
            height: 52,
            fontSize: 17,
            onPressed: () => goToTab(context, AppTab.stores),
          ),
        ],
      ],
    );
  }
}

class _ClaimedRewardCard extends StatelessWidget {
  const _ClaimedRewardCard({required this.claimed});

  final ClaimedReward claimed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(22)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(claimed.reward.name, style: AppText.cardTitle.copyWith(fontSize: 19)),
                Text(claimed.storeName, style: AppText.body.copyWith(height: 1.4)),
                Text(claimed.dateLabel, style: AppText.small.copyWith(color: AppColors.greyText)),
              ],
            ),
          ),
          if (claimed.status == RewardStatus.ready) ...[
            const SizedBox(width: 12),
            AppButton(
              label: 'Show QR',
              height: 48,
              fontSize: 17,
              radius: 14,
              isExpanded: false,
              onPressed: () => openPage<void>(context, RewardQrScreen(claimed: claimed)),
            ),
          ],
        ],
      ),
    );
  }
}

class _NoRewardsCard extends StatelessWidget {
  const _NoRewardsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 26, 22, 22),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(26)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppArt('art/ok_hand', width: 92, height: 92),
          const SizedBox(height: 14),
          Text('No rewards claimed yet', style: AppText.sheetTitle.copyWith(fontSize: 24)),
          const SizedBox(height: 6),
          const Text(
            'Solve puzzles to earn points, then claim a reward. '
            'It will wait for you here.',
            style: AppText.body,
          ),
          const SizedBox(height: 18),
          AppButton(label: 'Play and earn points', onPressed: () => goToTab(context, AppTab.play)),
        ],
      ),
    );
  }
}

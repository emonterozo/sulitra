import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/segmented_tabs.dart';

class MyRewardsScreen extends StatefulWidget {
  const MyRewardsScreen({super.key});

  @override
  State<MyRewardsScreen> createState() => _MyRewardsScreenState();
}

class _MyRewardsScreenState extends State<MyRewardsScreen> {
  static const bool _hasClaimed = true;
  int _tab = 0;

  late final List<List<ClaimedRewardCard>> _rewards = [
    [
      ClaimedRewardCard(
        rewardName: 'Three free pandesal',
        storeName: 'Kanto Bakery',
        dateLabel: 'Use by January 5',
        onShowQr: () {},
      ),
    ],
    const [
      ClaimedRewardCard(
        rewardName: 'Free pearl add-on',
        storeName: 'Milky Tea House',
        dateLabel: 'Used on December 12',
      ),
    ],
    const [
      ClaimedRewardCard(
        rewardName: '10% off any pot',
        storeName: 'Luntian Plants',
        dateLabel: 'Expired on December 1',
      ),
    ],
  ];

  static const _tabs = ['Ready', 'Used', 'Expired'];

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'My rewards',
      titleGap: 18,
      background: AppColors.warmCream,
      children: [
        if (!_hasClaimed) ...[
          const SizedBox(height: 20),
          _NoRewardsCard(onPlay: () {}),
        ] else ...[
          const SizedBox(height: 16),
          SegmentedTabs(
            labels: _tabs,
            selected: _tab,
            onSelected: (index) => setState(() => _tab = index),
          ),
          const SizedBox(height: 16),
          if (_rewards[_tab].isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Text(
                'No ${_tabs[_tab].toLowerCase()} rewards',
                textAlign: TextAlign.center,
                style: AppText.body,
              ),
            ),
          Column(spacing: 12, children: _rewards[_tab]),
          const SizedBox(height: 16),
          AppButton(
            label: 'Find more rewards',
            style: AppButtonStyle.outline,
            height: 52,
            fontSize: 17,
            onPressed: () {},
          ),
        ],
      ],
    );
  }
}

class ClaimedRewardCard extends StatelessWidget {
  const ClaimedRewardCard({
    super.key,
    required this.rewardName,
    required this.storeName,
    required this.dateLabel,
    this.onShowQr,
  });

  final String rewardName;
  final String storeName;
  final String dateLabel;
  final VoidCallback? onShowQr;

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
                Text(rewardName, style: AppText.cardTitle.copyWith(fontSize: 19)),
                Text(storeName, style: AppText.body.copyWith(height: 1.4)),
                Text(dateLabel, style: AppText.small.copyWith(color: AppColors.greyText)),
              ],
            ),
          ),
          if (onShowQr != null) ...[
            const SizedBox(width: 12),
            AppButton(
              label: 'Show QR',
              height: 48,
              fontSize: 17,
              radius: 14,
              isExpanded: false,
              onPressed: onShowQr!,
            ),
          ],
        ],
      ),
    );
  }
}

class _NoRewardsCard extends StatelessWidget {
  const _NoRewardsCard({required this.onPlay});

  final VoidCallback onPlay;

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
          AppButton(label: 'Play and earn points', onPressed: onPlay),
        ],
      ),
    );
  }
}

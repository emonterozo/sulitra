import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_sheet.dart';
import '../../widgets/menu_card.dart';
import '../../widgets/reward_summary_card.dart';

class ConfirmRewardSheet extends StatelessWidget {
  const ConfirmRewardSheet({super.key, required this.store, required this.reward});

  final Store store;
  final Reward reward;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final pointsLeft = state.points - reward.points;

    return AppSheet(
      title: 'Use ${formatNumber(reward.points)} points?',
      children: [
        const SizedBox(height: 18),
        RewardSummaryCard(rewardName: reward.name, detail: store.name),
        const SizedBox(height: 10),
        DividedColumn(
          children: [
            if (reward.minSpend != null) ...[
              _DetailRow('Most you can save', '₱${reward.maxDiscount}'),
              _DetailRow('Spend at least', '₱${reward.minSpend}'),
            ],
            _DetailRow('Points left after this', formatNumber(pointsLeft)),
            _DetailRow('Use it before', state.expiryOf(reward)),
            _DetailRow('Where to use it', '${store.name} only'),
          ],
        ),
        const SizedBox(height: 14),
        AppButton(label: 'Get this reward', onPressed: () => Navigator.of(context).pop(true)),
        const SizedBox(height: 4),
        AppButton(
          label: 'Not now',
          style: AppButtonStyle.text,
          height: 46,
          fontSize: 17,
          onPressed: () => Navigator.of(context).pop(false),
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        children: [
          Text(label, style: AppText.body),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: AppText.body.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}

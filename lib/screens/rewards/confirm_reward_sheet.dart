import 'package:material_ui/material_ui.dart';

import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_sheet.dart';
import '../../widgets/format_number.dart';
import '../../widgets/menu_card.dart';
import '../../widgets/reward_summary_card.dart';

class ConfirmRewardSheet extends StatelessWidget {
  const ConfirmRewardSheet({super.key});

  static const String _rewardName = '10% off any pot';
  static const String _storeName = 'Luntian Plants';
  static const int _points = 400;
  static const int _pointsLeft = 240;
  static const String _useBefore = 'January 6';
  static const int _maxSaving = 40;
  static const int _minSpend = 200;

  @override
  Widget build(BuildContext context) {
    return AppSheet(
      title: 'Use ${formatNumber(_points)} points?',
      children: [
        const SizedBox(height: 18),
        RewardSummaryCard(rewardName: _rewardName, detail: _storeName),
        const SizedBox(height: 10),
        DividedColumn(
          children: [
            _DetailRow('Most you can save', '₱$_maxSaving'),
            _DetailRow('Spend at least', '₱$_minSpend'),
            _DetailRow('Points left after this', formatNumber(_pointsLeft)),
            _DetailRow('Use it before', _useBefore),
            _DetailRow('Where to use it', '$_storeName only'),
          ],
        ),
        const SizedBox(height: 14),
        AppButton(label: 'Get this reward', onPressed: () {}),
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

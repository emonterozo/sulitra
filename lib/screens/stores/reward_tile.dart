import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/format_number.dart';

enum RewardAvailability { ready, notEnoughPoints, claimed, noneLeft, guest }

class RewardTile extends StatelessWidget {
  const RewardTile({
    super.key,
    required this.name,
    required this.points,
    required this.stock,
    required this.availability,
    required this.onRedeem,
    this.condition,
    this.pointsToGo = 0,
  });

  final String name;
  final int points;
  final String stock;
  final RewardAvailability availability;
  final VoidCallback onRedeem;
  final String? condition;
  final int pointsToGo;

  @override
  Widget build(BuildContext context) {
    final isHighlighted =
        availability == RewardAvailability.ready || availability == RewardAvailability.guest;

    return Container(
      constraints: const BoxConstraints(minHeight: 80),
      padding: const EdgeInsets.fromLTRB(16, 9, 10, 9),
      decoration: BoxDecoration(
        color: isHighlighted ? AppColors.warmCream : AppColors.mutedCard,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppText.bodyBold.copyWith(height: 1.3)),
                Text('${formatNumber(points)} points', style: AppText.small),
                if (condition != null) Text(condition!, style: AppText.small),
                Text(stock, style: AppText.small.copyWith(color: AppColors.greyText)),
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
            RewardAvailability.notEnoughPoints => _StatusLabel('${formatNumber(pointsToGo)} to go'),
            RewardAvailability.claimed => const _StatusLabel('Claimed'),
            RewardAvailability.noneLeft || RewardAvailability.guest => const SizedBox.shrink(),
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

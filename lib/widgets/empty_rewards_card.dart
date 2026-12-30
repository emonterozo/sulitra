import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_art.dart';

class EmptyRewardsCard extends StatelessWidget {
  const EmptyRewardsCard({super.key, required this.title, required this.message});

  const EmptyRewardsCard.notEnoughPoints(int pointsNeeded, {super.key})
    : title = 'No rewards ready yet',
      message = 'Earn $pointsNeeded more points to get your first one.';

  const EmptyRewardsCard.allClaimed({super.key})
    : title = 'You got them all',
      message = "Keep playing. We'll show new rewards here.";

  const EmptyRewardsCard.comingSoon({super.key})
    : title = 'Stores are coming soon',
      message = 'Play now and save up your points.';

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.softGreen,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          const AppArt('art/empty_gift_sleeping', width: 84, height: 102),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.cardTitle),
                const SizedBox(height: 4),
                Text(message, style: AppText.detail),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

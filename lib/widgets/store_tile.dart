import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'store_logo.dart';
import 'tag.dart';

class StoreTile extends StatelessWidget {
  const StoreTile({
    super.key,
    required this.name,
    required this.reward,
    required this.points,
    required this.category,
    required this.distance,
    required this.canAfford,
    required this.onTap,
    this.hasPromo = false,
    this.isCompact = false,
  });

  final String name;
  final String reward;
  final int points;
  final String category;
  final String distance;
  final bool canAfford;
  final bool hasPromo;
  final VoidCallback onTap;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: isCompact ? 72 : 91),
        child: Row(
          children: [
            StoreLogo(name[0], size: isCompact ? 52 : 60),
            SizedBox(width: isCompact ? 12 : 14),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppText.cardTitle.copyWith(fontSize: isCompact ? 18 : 19, height: 1.25),
                  ),
                  Text(
                    isCompact ? '$reward, $distance' : reward,
                    style: AppText.detail.copyWith(fontSize: isCompact ? 15 : 16, height: 1.35),
                  ),
                  if (!isCompact)
                    Text(
                      '$category, $distance',
                      style: AppText.small.copyWith(color: AppColors.greyText),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: 5,
              children: [
                Tag.points(points, color: canAfford ? AppColors.gold : AppColors.mutedTag),
                if (!isCompact && hasPromo)
                  const Tag('Promo', color: AppColors.softGreen, fontSize: 14),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

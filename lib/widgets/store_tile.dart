import 'package:material_ui/material_ui.dart';

import '../data/app_state.dart';
import '../data/models.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'store_logo.dart';
import 'tag.dart';

class StoreTile extends StatelessWidget {
  const StoreTile({super.key, required this.store, required this.onTap, this.isCompact = false});

  final Store store;
  final VoidCallback onTap;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final canAfford = AppStateScope.of(context).canAfford(store.mainReward);
    final hasPromo = (store.promo?.monthlyStock ?? 0) > 0;
    final category = '${store.category.label}, ${store.distance}';

    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: isCompact ? 72 : 91),
        child: Row(
          children: [
            StoreLogo(store.letter, size: isCompact ? 52 : 60),
            SizedBox(width: isCompact ? 12 : 14),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    store.name,
                    style: AppText.cardTitle.copyWith(fontSize: isCompact ? 18 : 19, height: 1.25),
                  ),
                  Text(
                    isCompact
                        ? '${store.mainReward.name}, ${store.distance}'
                        : store.mainReward.name,
                    style: AppText.detail.copyWith(fontSize: isCompact ? 15 : 16, height: 1.35),
                  ),
                  if (!isCompact)
                    Text(category, style: AppText.small.copyWith(color: AppColors.greyText)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: 5,
              children: [
                Tag.points(
                  store.mainReward.points,
                  color: canAfford ? AppColors.gold : AppColors.mutedTag,
                ),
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

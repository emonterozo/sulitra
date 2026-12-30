import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_page.dart';
import '../../widgets/menu_card.dart';

class PointsScreen extends StatelessWidget {
  const PointsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return AppPage(
      title: 'Points',
      titleGap: 18,
      background: AppColors.warmCream,
      children: [
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          decoration: BoxDecoration(
            color: AppColors.deepTeal,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'You have',
                  style: AppText.cardTitle.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),
                ),
              ),
              Text(
                '${state.points}',
                style: AppText.hero.copyWith(fontSize: 34, letterSpacing: 0, color: AppColors.gold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        MenuCard(children: [for (final entry in state.pointsHistory) _PointsRow(entry: entry)]),
      ],
    );
  }
}

class _PointsRow extends StatelessWidget {
  const _PointsRow({required this.entry});

  final PointsEntry entry;

  @override
  Widget build(BuildContext context) {
    final isEarned = entry.points > 0;
    final sign = isEarned ? '+' : '\u2212';

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 71),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(entry.title, style: AppText.bodyBold.copyWith(height: 1.3)),
                  Text(entry.detail, style: AppText.small.copyWith(color: AppColors.greyText)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '$sign${entry.points.abs()}',
              style: AppText.cardTitle.copyWith(
                color: isEarned ? AppColors.teal : AppColors.deepTeal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

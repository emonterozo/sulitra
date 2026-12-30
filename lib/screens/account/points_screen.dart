import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_page.dart';
import '../../widgets/format_number.dart';
import '../../widgets/menu_card.dart';

class PointsScreen extends StatelessWidget {
  const PointsScreen({super.key});

  static const int _points = 640;
  static const _history = [
    PointsRow(title: 'Level 11', detail: 'Today', points: 10),
    PointsRow(title: 'Hint', detail: 'Today', points: -5),
    PointsRow(title: 'Level 10', detail: 'Today', points: 10),
    PointsRow(
      title: 'Reserved: three free pandesal',
      detail: 'Yesterday, Kanto Bakery',
      points: -200,
    ),
    PointsRow(title: 'Daily puzzle', detail: 'Yesterday', points: 20),
    PointsRow(
      title: 'Returned: 10% off any pot',
      detail: 'December 1, reward expired',
      points: 400,
    ),
    PointsRow(title: 'Welcome gift', detail: 'November 20', points: 50),
  ];

  @override
  Widget build(BuildContext context) {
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
                formatNumber(_points),
                style: AppText.hero.copyWith(fontSize: 34, letterSpacing: 0, color: AppColors.gold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        MenuCard(children: _history),
      ],
    );
  }
}

class PointsRow extends StatelessWidget {
  const PointsRow({super.key, required this.title, required this.detail, required this.points});

  final String title;
  final String detail;
  final int points;

  @override
  Widget build(BuildContext context) {
    final isEarned = points > 0;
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
                  Text(title, style: AppText.bodyBold.copyWith(height: 1.3)),
                  Text(detail, style: AppText.small.copyWith(color: AppColors.greyText)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '$sign${points.abs()}',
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

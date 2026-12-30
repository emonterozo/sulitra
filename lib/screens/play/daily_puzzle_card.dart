import 'package:material_ui/material_ui.dart';

import '../../data/sample_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/tag.dart';

class DailyPuzzleCard extends StatelessWidget {
  const DailyPuzzleCard({
    super.key,
    required this.isDone,
    required this.isGuest,
    required this.onTap,
  });

  final bool isDone;
  final bool isGuest;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: isDone ? null : onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 9, 12, 9),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isDone ? AppColors.softGreen : AppColors.gold,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: AppIcon(isDone ? 'check' : 'daily_puzzle', size: 26),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Daily puzzle', style: AppText.cardTitle),
                    Text(
                      isGuest
                          ? 'Sign up to play'
                          : isDone
                          ? 'Done, new one at midnight'
                          : 'New one at midnight',
                      style: AppText.small,
                    ),
                  ],
                ),
              ),
              if (!isDone) ...[
                const SizedBox(width: 12),
                const Tag(
                  '+${SampleData.dailyPuzzlePoints} pts',
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  radius: 10,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

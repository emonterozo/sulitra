import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_art.dart';
import 'app_icon.dart';
import 'letter_tile.dart';

class StreakTracker extends StatelessWidget {
  const StreakTracker({super.key, required this.streakDays, required this.tilesDone});

  static const length = 7;

  final int streakDays;
  final int tilesDone;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: Text(
                streakDays == 0 ? 'Start your streak' : '$streakDays-day streak',
                style: AppText.section,
              ),
            ),
            const Text('Gift on day ${StreakTracker.length}', style: AppText.smallBold),
          ],
        ),
        const SizedBox(height: 10),
        Semantics(
          label: '$tilesDone of ${StreakTracker.length} days done',
          excludeSemantics: true,
          child: FittedBox(
            child: Row(
              spacing: 7,
              children: [
                for (var day = 1; day <= StreakTracker.length; day++)
                  _StreakDay(day: day, isDone: day <= tilesDone, isNext: day == tilesDone + 1),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StreakDay extends StatelessWidget {
  const _StreakDay({required this.day, required this.isDone, required this.isNext});

  final int day;
  final bool isDone;
  final bool isNext;

  @override
  Widget build(BuildContext context) {
    if (isDone || day == StreakTracker.length) {
      return Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isDone ? AppColors.gold : AppColors.softGreen,
          borderRadius: BorderRadius.circular(12),
        ),
        child: isDone
            ? const AppIcon('check', size: 22)
            : const AppArt('art/gift_happy_small', width: 30, height: 36),
      );
    }

    return LetterTile(
      '$day',
      fontSize: 20,
      color: isNext ? AppColors.white : AppColors.mutedTile,
      borderColor: isNext ? AppColors.teal : null,
    );
  }
}

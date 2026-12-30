import 'package:material_ui/material_ui.dart';

import '../../data/sample_data.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_sheet.dart';

class StreakGiftSheet extends StatelessWidget {
  const StreakGiftSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return AppSheet(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const AppArt('art/streak_gift', width: 302, height: 224),
        const SizedBox(height: 16),
        const Text(
          'You got ${SampleData.streakGiftHints} free hints!',
          textAlign: TextAlign.center,
          style: AppText.pageTitle,
        ),
        const SizedBox(height: 6),
        const Text(
          'You played ${SampleData.streakLength} days in a row. '
          'Use them on any puzzle.',
          textAlign: TextAlign.center,
          style: AppText.body,
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [for (var i = 0; i < SampleData.streakGiftHints; i++) const _HintToken()],
        ),
        const SizedBox(height: 22),
        AppButton(label: 'Keep playing', onPressed: () => Navigator.of(context).pop(true)),
        const SizedBox(height: 4),
        AppButton(
          label: 'Close',
          style: AppButtonStyle.text,
          height: 46,
          fontSize: 17,
          onPressed: () => Navigator.of(context).pop(false),
        ),
      ],
    );
  }
}

class _HintToken extends StatelessWidget {
  const _HintToken();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: AppColors.teal, borderRadius: BorderRadius.circular(18)),
      child: const AppIcon('hint', size: 30, color: AppColors.gold),
    );
  }
}

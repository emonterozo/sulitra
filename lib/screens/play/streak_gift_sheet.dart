import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_sheet.dart';

class StreakGiftSheet extends StatelessWidget {
  const StreakGiftSheet({super.key});

  static const int _hints = 2;
  static const int _days = 7;

  @override
  Widget build(BuildContext context) {
    return AppSheet(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const AppArt('art/streak_gift', width: 302, height: 224),
        const SizedBox(height: 16),
        Text('You got $_hints free hints!', textAlign: TextAlign.center, style: AppText.pageTitle),
        const SizedBox(height: 6),
        Text(
          'You played $_days days in a row. '
          'Use them on any puzzle.',
          textAlign: TextAlign.center,
          style: AppText.body,
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [for (var i = 0; i < _hints; i++) const _HintToken()],
        ),
        const SizedBox(height: 22),
        AppButton(label: 'Keep playing', onPressed: () {}),
        const SizedBox(height: 4),
        AppButton(
          label: 'Close',
          style: AppButtonStyle.text,
          height: 46,
          fontSize: 17,
          onPressed: () => closeSheet(context),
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

import 'package:material_ui/material_ui.dart';

import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_sheet.dart';

class UnusedRewardsSheet extends StatelessWidget {
  const UnusedRewardsSheet({super.key});

  static const int _limit = 3;

  @override
  Widget build(BuildContext context) {
    return AppSheet(
      title: 'Use a reward first',
      children: [
        const SizedBox(height: 8),
        Text(
          'You have $_limit rewards waiting. '
          'Use one at its store, then you can get another.',
          style: AppText.body,
        ),
        const SizedBox(height: 20),
        AppButton(label: 'See my rewards', onPressed: () {}),
        const SizedBox(height: 4),
        AppButton(
          label: 'Not now',
          style: AppButtonStyle.text,
          height: 46,
          fontSize: 17,
          onPressed: () => closeSheet(context),
        ),
      ],
    );
  }
}

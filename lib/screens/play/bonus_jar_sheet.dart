import 'package:material_ui/material_ui.dart';

import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_sheet.dart';
import '../../widgets/bonus_jar.dart';

class BonusJarSheet extends StatelessWidget {
  const BonusJarSheet({super.key});

  static const int _count = 4;

  static const _capacity = 10;

  bool get _isFull => _count == _capacity;

  @override
  Widget build(BuildContext context) {
    return AppSheet(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        BonusJar(count: _count, width: 84),
        const SizedBox(height: 14),
        Text(
          _isFull ? 'Jar full! 1 free hint' : 'Bonus words',
          textAlign: TextAlign.center,
          style: AppText.sheetTitle,
        ),
        const SizedBox(height: 6),
        Text(
          _isFull
              ? 'You found $_capacity bonus words. '
                    'Your free hint is ready, and the jar starts again.'
              : 'Real words that are not in the boxes go in the jar. '
                    'Find $_capacity to get 1 free hint.',
          textAlign: TextAlign.center,
          style: AppText.body,
        ),
        const SizedBox(height: 20),
        AppButton(label: 'Keep playing', onPressed: () => closeSheet(context)),
      ],
    );
  }
}

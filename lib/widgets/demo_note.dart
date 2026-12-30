import 'package:material_ui/material_ui.dart';

import '../data/sample_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';

class DemoNote extends StatelessWidget {
  const DemoNote(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    if (!SampleData.showDemoNotes) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.warmCream,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(message, textAlign: TextAlign.center, style: AppText.small),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../theme/app_text.dart';
import '../../widgets/app_link.dart';

class QuestionLink extends StatelessWidget {
  const QuestionLink({
    super.key,
    required this.question,
    required this.linkLabel,
    required this.onTap,
  });

  final String question;
  final String linkLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(question, style: AppText.body.copyWith(height: 1.4)),
        const SizedBox(width: 6),
        AppLink(label: linkLabel, onTap: onTap),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';

class ChangeEmailScreen extends StatefulWidget {
  const ChangeEmailScreen({super.key});

  @override
  State<ChangeEmailScreen> createState() => _ChangeEmailScreenState();
}

class _ChangeEmailScreenState extends State<ChangeEmailScreen> {
  static const String _currentEmail = 'maria@email.example';
  static const String? _error = null;
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Change your email',
      message: Text.rich(
        TextSpan(
          text: 'Your email now is ',
          children: [
            TextSpan(
              text: _currentEmail,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            const TextSpan(text: ". We'll send a code to the new one."),
          ],
        ),
        style: AppText.body,
      ),
      children: [
        const SizedBox(height: 24),
        AppTextField(
          label: 'New email',
          hint: 'you@email.com',
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          textInputAction: TextInputAction.done,
          onChanged: (_) {},
          error: _error,
        ),
        const SizedBox(height: 24),
        AppButton(label: 'Send code', onPressed: () {}),
      ],
    );
  }
}

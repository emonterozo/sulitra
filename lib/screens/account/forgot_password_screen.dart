import 'package:material_ui/material_ui.dart';

import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import 'question_link.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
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
      title: 'Forgot your password?',
      message: const Text(
        "Enter your email and we'll send a code to reset it. "
        'Your points are safe.',
        style: AppText.body,
      ),
      children: [
        const SizedBox(height: 24),
        AppTextField(
          label: 'Email',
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
        const SizedBox(height: 14),
        QuestionLink(question: 'Remember it?', linkLabel: 'Log in', onTap: () {}),
      ],
    );
  }
}

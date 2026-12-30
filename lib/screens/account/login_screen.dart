import 'package:material_ui/material_ui.dart';

import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_link.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/error_banner.dart';
import 'question_link.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const bool _hasError = false;
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Welcome back',
      message: const Text('Log in to use your points and rewards.', style: AppText.body),
      children: [
        if (_hasError) ...[
          const SizedBox(height: 16),
          const ErrorBanner(message: 'Wrong email or password. Try again or reset your password.'),
        ],
        const SizedBox(height: 24),
        AppTextField(
          label: 'Email',
          hint: 'you@email.com',
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          hasError: _hasError,
          onChanged: (_) {},
        ),
        const SizedBox(height: 12),
        AppTextField(
          label: 'Password',
          hint: 'Your password',
          controller: _password,
          isPassword: true,
          autofillHints: const [AutofillHints.password],
          textInputAction: TextInputAction.done,
          hasError: _hasError,
          onChanged: (_) {},
        ),
        Align(
          alignment: Alignment.centerRight,
          child: AppLink(label: 'Forgot password?', fontSize: 16, onTap: () {}),
        ),
        const SizedBox(height: 6),
        AppButton(label: 'Log in', onPressed: () {}),
        const SizedBox(height: 20),
        QuestionLink(question: 'New to Sulitra?', linkLabel: 'Sign up', onTap: () {}),
      ],
    );
  }
}

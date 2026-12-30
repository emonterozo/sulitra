import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../navigation.dart';
import '../../theme/app_text.dart';
import '../../validators.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_link.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/error_banner.dart';
import '../rewards/claim_flow.dart';
import 'email_screen.dart';
import 'question_link.dart';
import 'sign_up_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hasError = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _clearError(String _) {
    if (_hasError) setState(() => _hasError = false);
  }

  void _submit() {
    final isValid = Validators.isEmail(_email.text) && Validators.isPassword(_password.text);
    setState(() => _hasError = !isValid);
    if (!isValid) return;

    AppStateScope.read(context).logIn(_email.text.trim());
    if (!ClaimFlow.resume(context)) goToTab(context, AppTab.account);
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
          onChanged: _clearError,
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
          onChanged: _clearError,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: AppLink(
            label: 'Forgot password?',
            fontSize: 16,
            onTap: () =>
                openPage<void>(context, const EmailScreen(purpose: EmailPurpose.forgotPassword)),
          ),
        ),
        const SizedBox(height: 6),
        AppButton(label: 'Log in', onPressed: _submit),
        const SizedBox(height: 20),
        QuestionLink(
          question: 'New to Sulitra?',
          linkLabel: 'Sign up',
          onTap: () => replacePage(context, const SignUpScreen()),
        ),
      ],
    );
  }
}

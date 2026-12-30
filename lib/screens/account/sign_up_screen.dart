import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/sample_data.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../validators.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/error_banner.dart';
import 'login_screen.dart';
import 'question_link.dart';
import 'welcome_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  late final _termsTap = TapGestureRecognizer()
    ..onTap = () => openLink(context, Uri.parse(SampleData.termsUrl));
  late final _privacyTap = TapGestureRecognizer()
    ..onTap = () => openLink(context, Uri.parse(SampleData.privacyUrl));
  bool _hasAgreed = false;
  bool _isSubmitted = false;
  bool _isEmailTaken = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _termsTap.dispose();
    _privacyTap.dispose();
    super.dispose();
  }

  bool get _hasName => _name.text.trim().isNotEmpty;
  bool get _hasEmail => Validators.isEmail(_email.text);
  bool get _hasPassword => Validators.isPassword(_password.text);

  void _refresh(String _) => setState(() => _isEmailTaken = false);

  void _submit() {
    final email = _email.text.trim();
    final isTaken = email.toLowerCase() == SampleData.memberEmail;
    setState(() {
      _isSubmitted = true;
      _isEmailTaken = isTaken;
    });
    if (!_hasName || !_hasEmail || !_hasPassword || !_hasAgreed || isTaken) {
      return;
    }

    AppStateScope.read(context).signUp(name: _name.text.trim(), email: email);
    openPageFromHome(context, const WelcomeScreen());
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Create your account',
      message: const Text(
        'Get ${SampleData.welcomePoints} free points when you join.',
        style: AppText.body,
      ),
      children: [
        if (_isEmailTaken) ...[
          const SizedBox(height: 16),
          ErrorBanner(
            message: 'This email already has an account.',
            linkLabel: 'Log in instead',
            onLinkTap: () => replacePage(context, const LoginScreen()),
          ),
        ],
        const SizedBox(height: 24),
        AppTextField(
          label: 'Name',
          hint: SampleData.memberName,
          controller: _name,
          autofillHints: const [AutofillHints.name],
          onChanged: _refresh,
          error: _isSubmitted && !_hasName ? 'Enter your name' : null,
        ),
        const SizedBox(height: 12),
        AppTextField(
          label: 'Email',
          hint: 'you@email.com',
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          onChanged: _refresh,
          hasError: _isEmailTaken,
          error: _isSubmitted && !_hasEmail ? 'Enter a valid email address' : null,
        ),
        const SizedBox(height: 12),
        AppTextField(
          label: 'Password',
          hint: 'At least 8 characters',
          controller: _password,
          isPassword: true,
          autofillHints: const [AutofillHints.newPassword],
          textInputAction: TextInputAction.done,
          onChanged: _refresh,
          error: _isSubmitted && !_hasPassword ? 'Use at least 8 characters' : null,
        ),
        const SizedBox(height: 12),
        _TermsCheckbox(
          isChecked: _hasAgreed,
          onChanged: (value) => setState(() => _hasAgreed = value),
          termsTap: _termsTap,
          privacyTap: _privacyTap,
        ),
        if (_isSubmitted && !_hasAgreed) const FieldError('Please agree before you sign up'),
        const SizedBox(height: 10),
        AppButton(label: 'Sign up', onPressed: _submit),
        const SizedBox(height: 8),
        QuestionLink(
          question: 'Have an account?',
          linkLabel: 'Log in',
          onTap: () => replacePage(context, const LoginScreen()),
        ),
      ],
    );
  }
}

class _TermsCheckbox extends StatelessWidget {
  const _TermsCheckbox({
    required this.isChecked,
    required this.onChanged,
    required this.termsTap,
    required this.privacyTap,
  });

  static const _linkStyle = TextStyle(
    color: AppColors.teal,
    fontWeight: FontWeight.w700,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.teal,
  );

  final bool isChecked;
  final ValueChanged<bool> onChanged;
  final TapGestureRecognizer termsTap;
  final TapGestureRecognizer privacyTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 36,
          height: 44,
          child: Align(
            alignment: Alignment.centerLeft,
            child: SizedBox.square(
              dimension: 24,
              child: Checkbox(
                value: isChecked,
                semanticLabel: 'I agree to the Terms and Privacy Policy',
                onChanged: (value) => onChanged(value ?? false),
              ),
            ),
          ),
        ),
        Expanded(
          child: Text.rich(
            TextSpan(
              text: 'I agree to the ',
              children: [
                TextSpan(text: 'Terms and Conditions', style: _linkStyle, recognizer: termsTap),
                const TextSpan(text: ' and '),
                TextSpan(text: 'Privacy Policy', style: _linkStyle, recognizer: privacyTap),
              ],
            ),
            style: AppText.small.copyWith(height: 1.4),
          ),
        ),
      ],
    );
  }
}

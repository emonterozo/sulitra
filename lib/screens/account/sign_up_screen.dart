import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/error_banner.dart';
import 'question_link.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  static const String? _nameError = null;
  static const String? _emailError = null;
  static const String? _passwordError = null;
  static const String? _termsError = null;
  static const bool _isEmailTaken = false;
  static const int _welcomePoints = 50;
  bool _hasAgreed = false;
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Create your account',
      message: Text('Get $_welcomePoints free points when you join.', style: AppText.body),
      children: [
        if (_isEmailTaken) ...[
          const SizedBox(height: 16),
          ErrorBanner(
            message: 'This email already has an account.',
            linkLabel: 'Log in instead',
            onLinkTap: () {},
          ),
        ],
        const SizedBox(height: 24),
        AppTextField(
          label: 'Name',
          hint: 'Your name',
          controller: _name,
          autofillHints: const [AutofillHints.name],
          onChanged: (_) {},
          error: _nameError,
        ),
        const SizedBox(height: 12),
        AppTextField(
          label: 'Email',
          hint: 'you@email.com',
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          onChanged: (_) {},
          hasError: _isEmailTaken,
          error: _emailError,
        ),
        const SizedBox(height: 12),
        AppTextField(
          label: 'Password',
          hint: 'At least 8 characters',
          controller: _password,
          isPassword: true,
          autofillHints: const [AutofillHints.newPassword],
          textInputAction: TextInputAction.done,
          onChanged: (_) {},
          error: _passwordError,
        ),
        const SizedBox(height: 12),
        _TermsCheckbox(
          isChecked: _hasAgreed,
          onChanged: (value) => setState(() => _hasAgreed = value),
          onTerms: () {},
          onPrivacy: () {},
        ),
        if (_termsError != null) FieldError(_termsError!),
        const SizedBox(height: 10),
        AppButton(label: 'Sign up', onPressed: () {}),
        const SizedBox(height: 8),
        QuestionLink(question: 'Have an account?', linkLabel: 'Log in', onTap: () {}),
      ],
    );
  }
}

class _TermsCheckbox extends StatefulWidget {
  const _TermsCheckbox({
    required this.isChecked,
    required this.onChanged,
    required this.onTerms,
    required this.onPrivacy,
  });

  static const _linkStyle = TextStyle(
    color: AppColors.teal,
    fontWeight: FontWeight.w700,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.teal,
  );

  final bool isChecked;
  final ValueChanged<bool> onChanged;
  final VoidCallback onTerms;
  final VoidCallback onPrivacy;

  @override
  State<_TermsCheckbox> createState() => _TermsCheckboxState();
}

class _TermsCheckboxState extends State<_TermsCheckbox> {
  late final _termsTap = TapGestureRecognizer()..onTap = _openTerms;
  late final _privacyTap = TapGestureRecognizer()..onTap = _openPrivacy;

  void _openTerms() => widget.onTerms();

  void _openPrivacy() => widget.onPrivacy();

  @override
  void dispose() {
    _termsTap.dispose();
    _privacyTap.dispose();
    super.dispose();
  }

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
                value: widget.isChecked,
                semanticLabel: 'I agree to the Terms and Privacy Policy',
                onChanged: (value) => widget.onChanged(value ?? false),
              ),
            ),
          ),
        ),
        Expanded(
          child: Text.rich(
            TextSpan(
              text: 'I agree to the ',
              children: [
                TextSpan(
                  text: 'Terms and Conditions',
                  style: _TermsCheckbox._linkStyle,
                  recognizer: _termsTap,
                ),
                const TextSpan(text: ' and '),
                TextSpan(
                  text: 'Privacy Policy',
                  style: _TermsCheckbox._linkStyle,
                  recognizer: _privacyTap,
                ),
              ],
            ),
            style: AppText.small.copyWith(height: 1.4),
          ),
        ),
      ],
    );
  }
}

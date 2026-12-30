import 'package:material_ui/material_ui.dart';

import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../validators.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/message_page.dart';
import 'login_screen.dart';

enum NewPasswordPurpose { reset, change }

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key, required this.purpose});

  final NewPasswordPurpose purpose;

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _password = TextEditingController();
  final _repeated = TextEditingController();
  bool _isSubmitted = false;

  bool get _isLongEnough => Validators.isPassword(_password.text);

  bool get _isMatching {
    return _password.text.isNotEmpty && _password.text == _repeated.text;
  }

  @override
  void dispose() {
    _password.dispose();
    _repeated.dispose();
    super.dispose();
  }

  void _refresh(String _) => setState(() {});

  void _submit() {
    setState(() => _isSubmitted = true);
    if (!_isLongEnough || !_isMatching) return;
    replacePage(context, PasswordChangedScreen(purpose: widget.purpose));
  }

  @override
  Widget build(BuildContext context) {
    final error = !_isSubmitted
        ? null
        : !_isLongEnough
        ? 'Use at least 8 characters'
        : !_isMatching
        ? 'The passwords do not match'
        : null;

    return AppPage(
      title: 'Create a new password',
      message: const Text("Choose one you don't use anywhere else.", style: AppText.body),
      children: [
        const SizedBox(height: 18),
        AppTextField(
          label: 'New password',
          hint: 'At least 8 characters',
          controller: _password,
          isPassword: true,
          autofillHints: const [AutofillHints.newPassword],
          onChanged: _refresh,
        ),
        const SizedBox(height: 18),
        AppTextField(
          label: 'Repeat new password',
          hint: 'Type it again',
          controller: _repeated,
          isPassword: true,
          autofillHints: const [AutofillHints.newPassword],
          textInputAction: TextInputAction.done,
          onChanged: _refresh,
        ),
        const SizedBox(height: 18),
        _PasswordRule('At least 8 characters', isMet: _isLongEnough),
        const SizedBox(height: 10),
        _PasswordRule('Both passwords match', isMet: _isMatching),
        if (error != null) FieldError(error),
        const SizedBox(height: 24),
        AppButton(label: 'Save new password', onPressed: _submit),
      ],
    );
  }
}

class _PasswordRule extends StatelessWidget {
  const _PasswordRule(this.label, {required this.isMet});

  final String label;
  final bool isMet;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: isMet,
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isMet ? AppColors.teal : AppColors.uncheckedRule,
              shape: BoxShape.circle,
            ),
            child: const AppIcon('check', size: 14, color: AppColors.white),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: AppText.body)),
        ],
      ),
    );
  }
}

class PasswordChangedScreen extends StatelessWidget {
  const PasswordChangedScreen({super.key, required this.purpose});

  final NewPasswordPurpose purpose;

  @override
  Widget build(BuildContext context) {
    final isReset = purpose == NewPasswordPurpose.reset;

    return MessagePage(
      art: 'art/ok_hand',
      artWidth: 130,
      topGap: 100,
      title: 'Password changed',
      message: isReset
          ? 'You can now log in with your new password.'
          : 'Use your new password next time you log in.',
      buttonLabel: isReset ? 'Log in' : 'Back to Profile',
      onPressed: () =>
          isReset ? openPageFromHome(context, const LoginScreen()) : Navigator.of(context).pop(),
    );
  }
}

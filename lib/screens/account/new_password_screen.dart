import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/message_page.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  static const bool _isLongEnough = false;
  static const bool _isMatching = false;
  static const String? _error = null;
  final _password = TextEditingController();
  final _repeated = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    _repeated.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          onChanged: (_) {},
        ),
        const SizedBox(height: 18),
        AppTextField(
          label: 'Repeat new password',
          hint: 'Type it again',
          controller: _repeated,
          isPassword: true,
          autofillHints: const [AutofillHints.newPassword],
          textInputAction: TextInputAction.done,
          onChanged: (_) {},
        ),
        const SizedBox(height: 18),
        _PasswordRule('At least 8 characters', isMet: _isLongEnough),
        const SizedBox(height: 10),
        _PasswordRule('Both passwords match', isMet: _isMatching),
        if (_error != null) FieldError(_error!),
        const SizedBox(height: 24),
        AppButton(label: 'Save new password', onPressed: () {}),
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
  const PasswordChangedScreen({super.key});

  static const bool _isReset = true;

  @override
  Widget build(BuildContext context) {
    return MessagePage(
      art: 'art/ok_hand',
      artWidth: 130,
      topGap: 100,
      title: 'Password changed',
      message: _isReset
          ? 'You can now log in with your new password.'
          : 'Use your new password next time you log in.',
      buttonLabel: _isReset ? 'Log in' : 'Back to Profile',
      onPressed: () {},
    );
  }
}

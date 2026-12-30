import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../navigation.dart';
import '../../theme/app_text.dart';
import '../../validators.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import 'code_screen.dart';
import 'new_password_screen.dart';
import 'question_link.dart';

enum EmailPurpose { forgotPassword, changeEmail }

class EmailScreen extends StatefulWidget {
  const EmailScreen({super.key, required this.purpose});

  final EmailPurpose purpose;

  @override
  State<EmailScreen> createState() => _EmailScreenState();
}

class _EmailScreenState extends State<EmailScreen> {
  final _email = TextEditingController();
  bool _isSubmitted = false;

  bool get _isForgot => widget.purpose == EmailPurpose.forgotPassword;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _isSubmitted = true);
    if (!Validators.isEmail(_email.text)) return;

    final email = _email.text.trim();
    await openPage<void>(context, _isForgot ? _resetCode(email) : _changeCode(email));
  }

  Widget _resetCode(String email) {
    return CodeScreen(
      title: 'Check your email',
      message: TextSpan(
        text: 'If ',
        children: [
          TextSpan(
            text: email,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          const TextSpan(text: ' has an account, we sent it a 6-digit code.'),
        ],
      ),
      buttonLabel: 'Continue',
      onVerified: (context) =>
          replacePage(context, const NewPasswordScreen(purpose: NewPasswordPurpose.reset)),
    );
  }

  Widget _changeCode(String email) {
    return CodeScreen(
      title: 'Check your email',
      message: const TextSpan(text: 'Enter the 6-digit code we sent to your new email.'),
      buttonLabel: 'Save new email',
      onVerified: (context) {
        AppStateScope.read(context).updateEmail(email);
        Navigator.of(context)
          ..pop()
          ..pop();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentEmail = AppStateScope.of(context).email;
    final isInvalid = _isSubmitted && !Validators.isEmail(_email.text);

    return AppPage(
      title: _isForgot ? 'Forgot your password?' : 'Change your email',
      message: _isForgot
          ? const Text(
              "Enter your email and we'll send a code to reset it. "
              'Your points are safe.',
              style: AppText.body,
            )
          : Text.rich(
              TextSpan(
                text: 'Your email now is ',
                children: [
                  TextSpan(
                    text: currentEmail,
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
          label: _isForgot ? 'Email' : 'New email',
          hint: 'you@email.com',
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          textInputAction: TextInputAction.done,
          onChanged: (_) => setState(() => _isSubmitted = false),
          error: isInvalid ? 'Enter a valid email address' : null,
        ),
        const SizedBox(height: 24),
        AppButton(label: 'Send code', onPressed: _submit),
        if (_isForgot) ...[
          const SizedBox(height: 14),
          QuestionLink(
            question: 'Remember it?',
            linkLabel: 'Log in',
            onTap: () => Navigator.of(context).pop(),
          ),
        ],
      ],
    );
  }
}

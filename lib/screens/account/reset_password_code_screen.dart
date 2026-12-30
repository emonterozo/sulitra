import 'package:material_ui/material_ui.dart';

import '../../widgets/code_page.dart';

class ResetPasswordCodeScreen extends StatefulWidget {
  const ResetPasswordCodeScreen({super.key});

  @override
  State<ResetPasswordCodeScreen> createState() => _ResetPasswordCodeScreenState();
}

class _ResetPasswordCodeScreenState extends State<ResetPasswordCodeScreen> {
  static const String? _error = null;
  static const _isLocked = false;
  static const _resendTimeLeft = '0:42';

  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CodePage(
      title: 'Check your email',
      message: const TextSpan(
        text: 'If ',
        children: [
          TextSpan(
            text: 'maria@email.example',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          TextSpan(text: ' has an account, we sent it a 6-digit code.'),
        ],
      ),
      buttonLabel: 'Continue',
      codeController: _code,
      error: _error,
      isLocked: _isLocked,
      resendTimeLeft: _resendTimeLeft,
      onSubmit: () {},
      onResend: () {},
      onGoBack: () {},
      onGetHelp: () {},
    );
  }
}

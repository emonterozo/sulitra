import 'package:material_ui/material_ui.dart';

import '../../widgets/code_page.dart';

class ChangePasswordCodeScreen extends StatefulWidget {
  const ChangePasswordCodeScreen({super.key});

  @override
  State<ChangePasswordCodeScreen> createState() => _ChangePasswordCodeScreenState();
}

class _ChangePasswordCodeScreenState extends State<ChangePasswordCodeScreen> {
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
        text: 'To change your password, enter the 6-digit code we sent to ',
        children: [
          TextSpan(
            text: 'maria@email.example',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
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

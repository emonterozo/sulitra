import 'package:material_ui/material_ui.dart';

import '../../widgets/code_page.dart';

class ChangeEmailCodeScreen extends StatefulWidget {
  const ChangeEmailCodeScreen({super.key});

  @override
  State<ChangeEmailCodeScreen> createState() => _ChangeEmailCodeScreenState();
}

class _ChangeEmailCodeScreenState extends State<ChangeEmailCodeScreen> {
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
      message: const TextSpan(text: 'Enter the 6-digit code we sent to your new email.'),
      buttonLabel: 'Save new email',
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

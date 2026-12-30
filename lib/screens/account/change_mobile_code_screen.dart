import 'package:material_ui/material_ui.dart';

import '../../widgets/code_page.dart';

class ChangeMobileCodeScreen extends StatefulWidget {
  const ChangeMobileCodeScreen({super.key});

  @override
  State<ChangeMobileCodeScreen> createState() => _ChangeMobileCodeScreenState();
}

class _ChangeMobileCodeScreenState extends State<ChangeMobileCodeScreen> {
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
      title: 'Enter the code',
      message: const TextSpan(
        text: 'Sent by text to ',
        children: [
          TextSpan(
            text: '0900 000 0000',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          TextSpan(text: '.'),
        ],
      ),
      buttonLabel: 'Save new number',
      codeController: _code,
      error: _error,
      isLocked: _isLocked,
      resendTimeLeft: _resendTimeLeft,
      changeLabel: 'Change number',
      onSubmit: () {},
      onResend: () {},
      onGoBack: () {},
      onGetHelp: () {},
    );
  }
}

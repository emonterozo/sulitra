import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../data/sample_data.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_link.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/code_input.dart';
import '../../widgets/demo_note.dart';
import '../../widgets/error_banner.dart';
import 'help_screen.dart';

class CodeScreen extends StatefulWidget {
  const CodeScreen({
    super.key,
    required this.title,
    required this.message,
    required this.buttonLabel,
    required this.onVerified,
    this.header,
    this.changeLabel,
  });

  final String title;
  final TextSpan message;
  final String buttonLabel;
  final void Function(BuildContext context) onVerified;
  final Widget? header;
  final String? changeLabel;

  @override
  State<CodeScreen> createState() => _CodeScreenState();
}

class _CodeScreenState extends State<CodeScreen> {
  static const _resendSeconds = 60;
  static const _maxAttempts = 5;

  final _code = TextEditingController();
  late final Timer _timer;
  int _secondsLeft = _resendSeconds;
  int _attempts = 0;
  String? _error;

  bool get _isLocked => _attempts >= _maxAttempts;

  String get _timeLeft {
    final seconds = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '${_secondsLeft ~/ 60}:$seconds';
  }

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsLeft > 0) setState(() => _secondsLeft--);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _code.dispose();
    super.dispose();
  }

  void _resend() {
    _code.clear();
    setState(() {
      _secondsLeft = _resendSeconds;
      _error = null;
    });
  }

  void _verify() {
    if (_code.text == SampleData.demoCode) {
      widget.onVerified(context);
      return;
    }
    setState(() {
      if (_code.text.length < CodeInput.length) {
        _error = 'Enter all ${CodeInput.length} digits';
      } else {
        _attempts++;
        _error = 'That code is not right. Try again.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      header: widget.header,
      title: widget.title,
      titleGap: 24,
      message: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text.rich(widget.message, style: AppText.body),
          if (widget.changeLabel != null)
            AppLink(
              label: widget.changeLabel!,
              height: 32,
              onTap: () => Navigator.of(context).pop(),
            ),
        ],
      ),
      children: _isLocked ? _lockedContent(context) : _codeContent(),
    );
  }

  List<Widget> _codeContent() {
    return [
      const SizedBox(height: 26),
      CodeInput(
        controller: _code,
        hasError: _error != null,
        onChanged: (_) {
          if (_error != null) setState(() => _error = null);
        },
      ),
      if (_error != null) FieldError(_error!),
      const SizedBox(height: 24),
      AppButton(label: widget.buttonLabel, onPressed: _verify),
      const SizedBox(height: 14),
      SizedBox(
        height: 48,
        child: Center(
          child: _secondsLeft > 0
              ? Text(
                  'Resend code in $_timeLeft',
                  style: AppText.body.copyWith(color: AppColors.greyText),
                )
              : AppLink(label: 'Resend code', isUnderlined: false, onTap: _resend),
        ),
      ),
      const DemoNote('Demo only: the code is ${SampleData.demoCode}'),
    ];
  }

  List<Widget> _lockedContent(BuildContext context) {
    return [
      const SizedBox(height: 16),
      const ErrorBanner(message: 'Too many wrong codes. You can get a new one in 10 minutes.'),
      if (widget.header != null) ...[
        const SizedBox(height: 14),
        const Text(
          "Your reward and points are still reserved, so you won't lose them.",
          style: AppText.body,
        ),
      ],
      const SizedBox(height: 22),
      AppButton(
        label: widget.header == null ? 'Go back' : 'Back to the store',
        onPressed: () {
          final navigator = Navigator.of(context)..pop();
          if (widget.header != null) navigator.pop();
        },
      ),
      const SizedBox(height: 10),
      AppButton(
        label: 'Get help',
        style: AppButtonStyle.outline,
        height: 52,
        fontSize: 17,
        onPressed: () => openPage<void>(context, const HelpScreen()),
      ),
    ];
  }
}

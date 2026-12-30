import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_button.dart';
import 'app_link.dart';
import 'app_page.dart';
import 'app_text_field.dart';
import 'code_input.dart';
import 'error_banner.dart';

class CodePage extends StatelessWidget {
  const CodePage({
    super.key,
    required this.title,
    required this.message,
    required this.buttonLabel,
    required this.codeController,
    required this.onSubmit,
    required this.onResend,
    required this.onGoBack,
    required this.onGetHelp,
    this.onChanged,
    this.error,
    this.resendTimeLeft,
    this.header,
    this.changeLabel,
    this.onChange,
    this.isLocked = false,
  });

  final String title;
  final TextSpan message;
  final String buttonLabel;
  final TextEditingController codeController;
  final VoidCallback onSubmit;
  final VoidCallback onResend;
  final VoidCallback onGoBack;
  final VoidCallback onGetHelp;
  final ValueChanged<String>? onChanged;
  final String? error;
  final String? resendTimeLeft;
  final Widget? header;
  final String? changeLabel;
  final VoidCallback? onChange;
  final bool isLocked;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      header: header,
      title: title,
      titleGap: 24,
      message: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text.rich(message, style: AppText.body),
          if (changeLabel != null)
            AppLink(
              label: changeLabel!,
              height: 32,
              onTap: onChange ?? () => Navigator.of(context).maybePop(),
            ),
        ],
      ),
      children: isLocked ? _lockedContent() : _codeContent(),
    );
  }

  List<Widget> _codeContent() {
    return [
      const SizedBox(height: 26),
      CodeInput(
        controller: codeController,
        hasError: error != null,
        onChanged: onChanged ?? (_) {},
      ),
      if (error != null) FieldError(error!),
      const SizedBox(height: 24),
      AppButton(label: buttonLabel, onPressed: onSubmit),
      const SizedBox(height: 14),
      SizedBox(
        height: 48,
        child: Center(
          child: resendTimeLeft != null
              ? Text(
                  'Resend code in $resendTimeLeft',
                  style: AppText.body.copyWith(color: AppColors.greyText),
                )
              : AppLink(label: 'Resend code', isUnderlined: false, onTap: onResend),
        ),
      ),
    ];
  }

  List<Widget> _lockedContent() {
    return [
      const SizedBox(height: 16),
      const ErrorBanner(message: 'Too many wrong codes. You can get a new one in 10 minutes.'),
      if (header != null) ...[
        const SizedBox(height: 14),
        const Text(
          "Your reward and points are still reserved, so you won't lose them.",
          style: AppText.body,
        ),
      ],
      const SizedBox(height: 22),
      AppButton(label: header == null ? 'Go back' : 'Back to the store', onPressed: onGoBack),
      const SizedBox(height: 10),
      AppButton(
        label: 'Get help',
        style: AppButtonStyle.outline,
        height: 52,
        fontSize: 17,
        onPressed: onGetHelp,
      ),
    ];
  }
}

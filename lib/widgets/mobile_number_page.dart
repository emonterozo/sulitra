import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_button.dart';
import 'app_page.dart';
import 'app_text_field.dart';
import 'mobile_number_formatter.dart';

class MobileNumberPage extends StatelessWidget {
  const MobileNumberPage({
    super.key,
    required this.mobileController,
    required this.onSubmit,
    this.onChanged,
    this.currentMobile,
    this.rewardCard,
    this.isValid = false,
    this.error,
  });

  final TextEditingController mobileController;
  final VoidCallback onSubmit;
  final ValueChanged<String>? onChanged;
  final String? currentMobile;
  final Widget? rewardCard;
  final bool isValid;
  final String? error;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      header: rewardCard,
      title: currentMobile != null ? 'Change your number' : 'Verify your number',
      message: currentMobile != null
          ? Text.rich(
              TextSpan(
                text: 'Your number now is ',
                children: [
                  TextSpan(
                    text: currentMobile,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  const TextSpan(text: ". We'll text a code to the new one."),
                ],
              ),
              style: AppText.body,
            )
          : const Text(
              "We'll text you a 6-digit code. You only do this once, "
              'before your first reward.',
              style: AppText.body,
            ),
      children: [
        const SizedBox(height: 24),
        AppTextField(
          label: currentMobile != null ? 'New mobile number' : 'Mobile number',
          hint: '0900 000 0000',
          controller: mobileController,
          height: 60,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.telephoneNumber],
          inputFormatters: [MobileNumberFormatter()],
          onChanged: onChanged,
          isValid: isValid,
          error: error,
        ),
        const SizedBox(height: 24),
        AppButton(label: 'Send code', onPressed: onSubmit),
        const SizedBox(height: 16),
        Text(
          "One number works with one account. We won't show it to stores.",
          style: AppText.small.copyWith(color: AppColors.greyText),
        ),
      ],
    );
  }
}

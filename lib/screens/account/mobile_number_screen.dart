import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/sample_data.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../validators.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/reward_summary_card.dart';
import '../rewards/claim_flow.dart';
import 'code_screen.dart';

class MobileNumberScreen extends StatefulWidget {
  const MobileNumberScreen({super.key, this.claim});

  final PendingClaim? claim;

  @override
  State<MobileNumberScreen> createState() => _MobileNumberScreenState();
}

class _MobileNumberScreenState extends State<MobileNumberScreen> {
  final _mobile = TextEditingController();
  bool _isSubmitted = false;

  @override
  void dispose() {
    _mobile.dispose();
    super.dispose();
  }

  String get _digits => digitsOnly(_mobile.text);
  bool get _isValid => Validators.isMobile(_digits);
  bool get _isTaken => _digits == SampleData.memberMobile;

  String? get _error {
    if (!_isSubmitted) return null;
    if (!_isValid) return 'Enter 11 digits, starting with 09';
    if (_isTaken) {
      return 'This number is already on another account. Use a different one.';
    }
    return null;
  }

  Widget? get _rewardCard {
    final claim = widget.claim;
    if (claim == null) return null;
    return RewardSummaryCard(
      rewardName: claim.reward.name,
      detail: 'Reserved for you at ${claim.store.name}',
    );
  }

  Future<void> _submit() async {
    setState(() => _isSubmitted = true);
    if (_error != null) return;

    final digits = _digits;
    final claim = widget.claim;
    await openPage<void>(
      context,
      CodeScreen(
        title: 'Enter the code',
        header: _rewardCard,
        message: TextSpan(
          text: 'Sent by text to ',
          children: [
            TextSpan(
              text: formatMobile(digits),
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            const TextSpan(text: '.'),
          ],
        ),
        changeLabel: 'Change number',
        buttonLabel: claim == null ? 'Save new number' : 'Verify and get my QR code',
        onVerified: (context) {
          AppStateScope.read(context).verifyMobile(digits);
          if (claim == null) {
            Navigator.of(context)
              ..pop()
              ..pop();
          } else {
            ClaimFlow.finish(context, claim.store, claim.reward);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentMobile = formatMobile(AppStateScope.of(context).mobile);

    return AppPage(
      header: _rewardCard,
      title: widget.claim == null ? 'Change your number' : 'Verify your number',
      message: widget.claim == null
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
          label: widget.claim == null ? 'New mobile number' : 'Mobile number',
          hint: '0900 000 0000',
          controller: _mobile,
          height: 60,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.telephoneNumber],
          inputFormatters: [_MobileFormatter()],
          onChanged: (_) => setState(() => _isSubmitted = false),
          isValid: _isValid,
          error: _error,
        ),
        const SizedBox(height: 24),
        AppButton(label: 'Send code', onPressed: _submit),
        const SizedBox(height: 16),
        Text(
          "One number works with one account. We won't show it to stores.",
          style: AppText.small.copyWith(color: AppColors.greyText),
        ),
      ],
    );
  }
}

class _MobileFormatter extends TextInputFormatter {
  static const _length = 11;

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = digitsOnly(newValue.text);
    final text = formatMobile(digits.substring(0, digits.length.clamp(0, _length)));
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

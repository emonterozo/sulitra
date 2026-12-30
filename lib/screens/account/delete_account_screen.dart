import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_sheet.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/menu_card.dart';
import '../../widgets/message_page.dart';

class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  final _password = TextEditingController();
  bool _isSubmitted = false;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _isSubmitted = true);
    if (_password.text.isEmpty) return;

    final isConfirmed = await showAppSheet<bool>(context, const _DeleteConfirmSheet());
    if (isConfirmed != true || !mounted) return;
    AppStateScope.read(context).logOut();
    openPageFromHome(context, const AccountDeletedScreen());
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Delete your account?',
      message: const Text("You can't undo this. You will lose:", style: AppText.body),
      children: [
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 3),
          decoration: BoxDecoration(
            color: AppColors.warmCream,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const DividedColumn(
            children: [
              _LossRow('All your points', "They can't be moved to another account"),
              _LossRow('Unused rewards', 'Their QR codes will stop working'),
              _LossRow('Your progress', 'Your levels and daily streak'),
            ],
          ),
        ),
        const SizedBox(height: 18),
        AppTextField(
          label: 'Enter your password to confirm',
          hint: 'Your password',
          controller: _password,
          isPassword: true,
          textInputAction: TextInputAction.done,
          onChanged: (_) => setState(() => _isSubmitted = false),
          error: _isSubmitted && _password.text.isEmpty ? 'Enter your password first' : null,
        ),
        const SizedBox(height: 24),
        AppButton(label: 'Delete my account', style: AppButtonStyle.danger, onPressed: _submit),
        const SizedBox(height: 10),
        AppButton(
          label: 'Keep my account',
          style: AppButtonStyle.outline,
          height: 52,
          fontSize: 17,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}

class _LossRow extends StatelessWidget {
  const _LossRow(this.title, this.detail);

  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppText.body.copyWith(fontWeight: FontWeight.w800)),
          Text(detail, style: AppText.detail),
        ],
      ),
    );
  }
}

class _DeleteConfirmSheet extends StatelessWidget {
  const _DeleteConfirmSheet();

  @override
  Widget build(BuildContext context) {
    return AppSheet(
      title: 'Delete for good?',
      children: [
        const SizedBox(height: 6),
        const Text(
          "Your points and unused rewards will be gone. We can't bring them "
          'back.',
          style: AppText.body,
        ),
        const SizedBox(height: 22),
        AppButton(label: 'Keep my account', onPressed: () => Navigator.of(context).pop(false)),
        const SizedBox(height: 10),
        AppButton(
          label: 'Yes, delete it',
          style: AppButtonStyle.dangerOutline,
          height: 52,
          fontSize: 17,
          onPressed: () => Navigator.of(context).pop(true),
        ),
      ],
    );
  }
}

class AccountDeletedScreen extends StatelessWidget {
  const AccountDeletedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MessagePage(
      art: 'art/account_deleted_shop',
      word: 'PAALAM',
      title: 'Your account is deleted',
      message: 'Thanks for playing. You can still solve puzzles as a guest.',
      buttonLabel: 'Go to Play',
      onPressed: () => goToTab(context, AppTab.play),
    );
  }
}

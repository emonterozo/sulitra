import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../validators.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_link.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_sheet.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/menu_card.dart';
import '../../widgets/tag.dart';
import '../../widgets/user_avatar.dart';
import 'avatar_sheet.dart';
import 'code_screen.dart';
import 'delete_account_screen.dart';
import 'email_screen.dart';
import 'mobile_number_screen.dart';
import 'new_password_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final _name = TextEditingController(text: AppStateScope.read(context).name);
  bool _isSubmitted = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _save() {
    setState(() => _isSubmitted = true);
    final name = _name.text.trim();
    if (name.isEmpty) return;
    AppStateScope.read(context).updateName(name);
    Navigator.of(context).pop();
  }

  Future<void> _changePassword(String email) async {
    await openPage<void>(
      context,
      CodeScreen(
        title: 'Check your email',
        message: TextSpan(
          text: 'To change your password, enter the 6-digit code we sent to ',
          children: [
            TextSpan(
              text: email,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
        buttonLabel: 'Continue',
        onVerified: (context) =>
            replacePage(context, const NewPasswordScreen(purpose: NewPasswordPurpose.change)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return AppPage(
      title: 'Profile',
      titleGap: 16,
      children: [
        const SizedBox(height: 14),
        Center(child: _AvatarButton(onTap: () => showAppSheet<void>(context, const AvatarSheet()))),
        const SizedBox(height: 12),
        AppTextField(
          label: 'Name',
          controller: _name,
          autofillHints: const [AutofillHints.name],
          textInputAction: TextInputAction.done,
          onChanged: (_) => setState(() => _isSubmitted = false),
          error: _isSubmitted && _name.text.trim().isEmpty ? 'Enter your name' : null,
        ),
        const SizedBox(height: 12),
        _LockedField(
          label: 'Email',
          value: state.email,
          onChange: () =>
              openPage<void>(context, const EmailScreen(purpose: EmailPurpose.changeEmail)),
        ),
        if (state.isNumberVerified) ...[
          const SizedBox(height: 12),
          _LockedField(
            label: 'Mobile number',
            value: formatMobile(state.mobile),
            isVerified: true,
            onChange: () => openPage<void>(context, const MobileNumberScreen()),
          ),
        ],
        const SizedBox(height: 18),
        AppButton(label: 'Save changes', onPressed: _save),
        const SizedBox(height: 14),
        DividedColumn(
          children: [
            MenuTile(
              icon: 'privacy',
              label: 'Change password',
              padding: 0,
              height: 51,
              onTap: () => _changePassword(state.email),
            ),
            MenuTile(
              icon: 'delete',
              label: 'Delete account',
              padding: 0,
              height: 51,
              color: AppColors.danger,
              iconColor: AppColors.danger,
              showArrow: false,
              onTap: () => openPage<void>(context, const DeleteAccountScreen()),
            ),
          ],
        ),
      ],
    );
  }
}

class _AvatarButton extends StatelessWidget {
  const _AvatarButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Change avatar',
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: 100,
          height: 92,
          child: Stack(
            children: [
              const Positioned(left: 6, top: 0, child: UserAvatar(size: 88)),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 38,
                  height: 38,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.teal,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 3),
                  ),
                  child: const AppIcon('edit', size: 17, color: AppColors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LockedField extends StatelessWidget {
  const _LockedField({
    required this.label,
    required this.value,
    required this.onChange,
    this.isVerified = false,
  });

  final String label;
  final String value;
  final VoidCallback onChange;
  final bool isVerified;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.label),
        const SizedBox(height: 5),
        Container(
          constraints: const BoxConstraints(minHeight: 52),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AppColors.warmCream,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(value, style: AppText.bodyBold),
                    if (isVerified)
                      const Tag('Verified', color: AppColors.softGreen, fontSize: 14, radius: 8),
                  ],
                ),
              ),
              AppLink(
                label: 'Change',
                semanticLabel: 'Change ${label.toLowerCase()}',
                fontSize: 16,
                isUnderlined: false,
                onTap: onChange,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

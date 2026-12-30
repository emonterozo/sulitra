import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_link.dart';
import '../../widgets/app_page.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/menu_card.dart';
import '../../widgets/tag.dart';
import '../../widgets/user_avatar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const String _name = 'Maria Santos';
  static const String _email = 'maria@email.example';
  static const String? _nameError = null;
  static const String _mobile = '0900 000 0000';
  static const String _avatar = 'assets/avatars/pandesal.svg';
  final _nameField = TextEditingController(text: _name);

  @override
  void dispose() {
    _nameField.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Profile',
      titleGap: 16,
      children: [
        const SizedBox(height: 14),
        Center(
          child: _AvatarButton(name: _name, asset: _avatar, onTap: () {}),
        ),
        const SizedBox(height: 12),
        AppTextField(
          label: 'Name',
          controller: _nameField,
          autofillHints: const [AutofillHints.name],
          textInputAction: TextInputAction.done,
          onChanged: (_) {},
          error: _nameError,
        ),
        const SizedBox(height: 12),
        _LockedField(label: 'Email', value: _email, onChange: () {}),
        const SizedBox(height: 12),
        _LockedField(label: 'Mobile number', value: _mobile, isVerified: true, onChange: () {}),
        const SizedBox(height: 18),
        AppButton(label: 'Save changes', onPressed: () {}),
        const SizedBox(height: 14),
        DividedColumn(
          children: [
            MenuTile(
              icon: 'privacy',
              label: 'Change password',
              padding: 0,
              height: 51,
              onTap: () {},
            ),
            MenuTile(
              icon: 'delete',
              label: 'Delete account',
              padding: 0,
              height: 51,
              color: AppColors.danger,
              iconColor: AppColors.danger,
              showArrow: false,
              onTap: () {},
            ),
          ],
        ),
      ],
    );
  }
}

class _AvatarButton extends StatelessWidget {
  const _AvatarButton({required this.name, required this.asset, required this.onTap});

  final String name;
  final String? asset;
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
              Positioned(
                left: 6,
                top: 0,
                child: UserAvatar(name: name, asset: asset, size: 88),
              ),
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

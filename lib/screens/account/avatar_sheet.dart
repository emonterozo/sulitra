import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_sheet.dart';

class AvatarSheet extends StatefulWidget {
  const AvatarSheet({super.key});

  @override
  State<AvatarSheet> createState() => _AvatarSheetState();
}

class _AvatarSheetState extends State<AvatarSheet> {
  static const List<String> _avatars = [
    'assets/avatars/pandesal.svg',
    'assets/avatars/kalamansi.svg',
    'assets/avatars/mango.svg',
    'assets/avatars/milk_tea.svg',
    'assets/avatars/sorbetes.svg',
    'assets/avatars/tarsier.svg',
    'assets/avatars/carabao.svg',
    'assets/avatars/araw.svg',
    'assets/avatars/letter_tile.svg',
  ];
  String _selected = _avatars.first;

  @override
  Widget build(BuildContext context) {
    return AppSheet(
      title: 'Choose your avatar',
      children: [
        const SizedBox(height: 18),
        GridView.count(
          crossAxisCount: 3,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.18,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            for (final avatar in _avatars)
              _AvatarOption(
                avatar: avatar,
                isSelected: avatar == _selected,
                onTap: () => setState(() => _selected = avatar),
              ),
          ],
        ),
        const SizedBox(height: 20),
        AppButton(label: 'Use this avatar', onPressed: () {}),
        const SizedBox(height: 4),
        AppButton(
          label: 'Cancel',
          style: AppButtonStyle.text,
          height: 46,
          fontSize: 17,
          onPressed: () => closeSheet(context),
        ),
      ],
    );
  }
}

class _AvatarOption extends StatelessWidget {
  const _AvatarOption({required this.avatar, required this.isSelected, required this.onTap});

  final String avatar;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      label: 'Avatar',
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: AspectRatio(
            aspectRatio: 1,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: isSelected ? AppColors.teal : AppColors.white, width: 4),
              ),
              child: SvgPicture.asset(avatar),
            ),
          ),
        ),
      ),
    );
  }
}

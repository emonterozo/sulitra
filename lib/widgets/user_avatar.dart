import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, required this.name, this.asset, this.size = 56});

  final String name;
  final String? asset;
  final double size;

  static String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.first.isEmpty) return '';
    final last = parts.length > 1 ? parts.last[0] : '';
    return '${parts.first[0]}$last'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final avatar = asset;

    if (avatar != null) {
      return SvgPicture.asset(avatar, width: size, height: size, excludeFromSemantics: true);
    }

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(color: AppColors.softGreen, shape: BoxShape.circle),
      child: Text(
        _initials(name),
        textScaler: TextScaler.noScaling,
        style: AppText.section.copyWith(fontSize: size * 0.37, color: AppColors.deepTeal),
      ),
    );
  }
}

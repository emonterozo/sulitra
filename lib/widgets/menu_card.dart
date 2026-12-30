import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_icon.dart';
import 'tag.dart';

class MenuCard extends StatelessWidget {
  const MenuCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: DividedColumn(indent: 18, children: children),
      ),
    );
  }
}

class DividedColumn extends StatelessWidget {
  const DividedColumn({super.key, required this.children, this.indent = 0});

  final List<Widget> children;
  final double indent;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, child) in children.indexed) ...[
          if (index > 0)
            Divider(
              height: 1,
              thickness: 1,
              indent: indent,
              endIndent: indent,
              color: AppColors.softGreen,
            ),
          child,
        ],
      ],
    );
  }
}

class MenuTile extends StatelessWidget {
  const MenuTile({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.badge,
    this.value,
    this.opensWeb = false,
    this.height = 57,
    this.padding = 18,
    this.color = AppColors.deepTeal,
    this.iconColor = AppColors.teal,
    this.showArrow = true,
  });

  final String icon;
  final String label;
  final VoidCallback? onTap;
  final String? badge;
  final String? value;
  final bool opensWeb;
  final double height;
  final double padding;
  final Color color;
  final Color iconColor;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: height),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: padding),
          child: Row(
            children: [
              AppIcon(icon, color: iconColor),
              const SizedBox(width: 14),
              Expanded(
                child: Text(label, style: AppText.bodyBold.copyWith(color: color)),
              ),
              if (badge != null) ...[Tag(badge!), const SizedBox(width: 14)],
              if (value != null)
                Text(value!, style: AppText.detail.copyWith(color: AppColors.greyText)),
              if (onTap != null && showArrow)
                AppIcon(opensWeb ? 'open_link' : 'chevron_right', size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

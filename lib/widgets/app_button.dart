import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';

enum AppButtonStyle { primary, outline, text, light, lightOutline, gold, danger, dangerOutline }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = AppButtonStyle.primary,
    this.height = 54,
    this.fontSize = 18,
    this.radius = 16,
    this.isExpanded = true,
    this.icon,
    this.foreground,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonStyle style;
  final double height;
  final double fontSize;
  final double radius;
  final bool isExpanded;
  final Widget? icon;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final (background, textColor, borderColor) = switch (style) {
      AppButtonStyle.primary => (AppColors.teal, AppColors.white, null),
      AppButtonStyle.outline => (AppColors.white, AppColors.teal, AppColors.teal),
      AppButtonStyle.text => (Colors.transparent, AppColors.teal, null),
      AppButtonStyle.light => (AppColors.white, AppColors.deepTeal, null),
      AppButtonStyle.lightOutline => (Colors.transparent, AppColors.white, AppColors.white),
      AppButtonStyle.gold => (AppColors.gold, AppColors.deepTeal, null),
      AppButtonStyle.danger => (AppColors.danger, AppColors.white, null),
      AppButtonStyle.dangerOutline => (AppColors.white, AppColors.danger, AppColors.danger),
    };

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: background,
        foregroundColor: foreground ?? textColor,
        minimumSize: Size(isExpanded ? double.infinity : 0, height),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        textStyle: AppText.bodyBold.copyWith(
          fontFamily: AppText.fontFamily,
          fontSize: fontSize,
          height: 1.2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: borderColor == null ? BorderSide.none : BorderSide(color: borderColor, width: 2),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[icon!, const SizedBox(width: 8)],
          Flexible(
            child: icon == null
                ? Text(label, textAlign: TextAlign.center)
                : FittedBox(fit: BoxFit.scaleDown, child: Text(label, maxLines: 1)),
          ),
        ],
      ),
    );
  }
}

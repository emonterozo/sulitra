import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';

class AppLink extends StatelessWidget {
  const AppLink({
    super.key,
    required this.label,
    required this.onTap,
    this.fontSize = 17,
    this.color = AppColors.teal,
    this.isUnderlined = true,
    this.height = 44,
    this.semanticLabel,
  });

  final String label;
  final VoidCallback onTap;
  final double fontSize;
  final Color color;
  final bool isUnderlined;
  final double height;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      excludeSemantics: semanticLabel != null,
      onTap: semanticLabel == null ? null : onTap,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: height),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Text(
              label,
              style: AppText.bodyBold.copyWith(
                fontSize: fontSize,
                color: color,
                decoration: isUnderlined ? TextDecoration.underline : null,
                decorationColor: color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

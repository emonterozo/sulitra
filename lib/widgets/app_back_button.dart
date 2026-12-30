import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'app_icon.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.onPressed, this.color = AppColors.deepTeal});

  final VoidCallback? onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Back',
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onPressed ?? () => Navigator.of(context).maybePop(),
          borderRadius: BorderRadius.circular(14),
          child: const SizedBox.square(
            dimension: 44,
            child: Center(child: AppIcon('arrow_back', size: 22, color: AppColors.white)),
          ),
        ),
      ),
    );
  }
}

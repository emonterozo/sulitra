import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_icon.dart';

class ViewSwitchButton extends StatelessWidget {
  const ViewSwitchButton({super.key, required this.showsMap, required this.onTap});

  final bool showsMap;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Material(
        color: AppColors.teal,
        borderRadius: BorderRadius.circular(27),
        elevation: 6,
        shadowColor: const Color(0x990A434B),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(27),
          child: SizedBox(
            height: 54,
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 20),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppIcon(showsMap ? 'list' : 'map', color: AppColors.white),
                  const SizedBox(width: 8),
                  Text(
                    showsMap ? 'List' : 'Map',
                    style: AppText.bodyBold.copyWith(color: AppColors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../data/app_state.dart';
import '../navigation.dart';
import '../screens/account/sign_up_screen.dart';
import '../theme/app_colors.dart';
import 'app_button.dart';
import 'points_pill.dart';

class PointsHeader extends StatelessWidget {
  const PointsHeader({super.key, this.background = AppColors.white});

  final Color background;

  @override
  Widget build(BuildContext context) {
    if (AppStateScope.of(context).isLoggedIn) {
      return PointsPill(background: background);
    }

    return AppButton(
      label: 'Sign up',
      height: 44,
      fontSize: 17,
      radius: 14,
      isExpanded: false,
      onPressed: () => openPage<void>(context, const SignUpScreen()),
    );
  }
}

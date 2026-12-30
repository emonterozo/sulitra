import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/sample_data.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/curved_tab_bar.dart';
import '../../widgets/menu_card.dart';
import 'guest_account_view.dart';
import 'member_account_view.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return ColoredBox(
      color: AppColors.warmCream,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 8, 20, CurvedTabBar.heightOf(context) + 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Account', style: AppText.pageTitle),
              const SizedBox(height: 16),
              if (state.isLoggedIn) MemberAccountView(state: state) else const GuestAccountView(),
            ],
          ),
        ),
      ),
    );
  }
}

List<Widget> aboutAppTiles(BuildContext context, {double height = 57}) {
  return [
    MenuTile(
      icon: 'terms',
      label: 'Terms and Conditions',
      opensWeb: true,
      height: height,
      onTap: () => openLink(context, Uri.parse(SampleData.termsUrl)),
    ),
    MenuTile(
      icon: 'privacy',
      label: 'Privacy Policy',
      opensWeb: true,
      height: height,
      onTap: () => openLink(context, Uri.parse(SampleData.privacyUrl)),
    ),
    MenuTile(icon: 'info', label: 'App version', value: SampleData.appVersion, height: height),
  ];
}

import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/curved_tab_bar.dart';
import '../../widgets/menu_card.dart';

class AccountLayout extends StatelessWidget {
  const AccountLayout({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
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
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}

List<Widget> aboutAppTiles({
  required String appVersion,
  required VoidCallback onTerms,
  required VoidCallback onPrivacy,
  double height = 57,
}) {
  return [
    MenuTile(
      icon: 'terms',
      label: 'Terms and Conditions',
      opensWeb: true,
      height: height,
      onTap: onTerms,
    ),
    MenuTile(
      icon: 'privacy',
      label: 'Privacy Policy',
      opensWeb: true,
      height: height,
      onTap: onPrivacy,
    ),
    MenuTile(icon: 'info', label: 'App version', value: appVersion, height: height),
  ];
}

import 'package:material_ui/material_ui.dart';

import '../../data/sample_data.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_button.dart';
import '../../widgets/menu_card.dart';
import 'account_screen.dart';
import 'login_screen.dart';
import 'sign_up_screen.dart';

class GuestAccountView extends StatelessWidget {
  const GuestAccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(22, 26, 22, 22),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(26),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AppArt(
                'logo/logo_on_white',
                width: 92,
                height: 80,
                alignment: Alignment.centerLeft,
              ),
              const SizedBox(height: 16),
              Text(
                'Sign up or log in',
                style: AppText.sheetTitle.copyWith(fontSize: 25, height: 1.25),
              ),
              const SizedBox(height: 6),
              const Text(
                'Earn points for each level and use them for rewards at any '
                'partner store.',
                style: AppText.body,
              ),
              const SizedBox(height: 20),
              AppButton(
                label: 'Sign up',
                onPressed: () => openPage<void>(context, const SignUpScreen()),
              ),
              const SizedBox(height: 10),
              AppButton(
                label: 'Log in',
                style: AppButtonStyle.outline,
                height: 52,
                fontSize: 17,
                onPressed: () => openPage<void>(context, const LoginScreen()),
              ),
              const SizedBox(height: 14),
              const Text.rich(
                TextSpan(
                  text: 'New accounts get ',
                  children: [
                    TextSpan(
                      text: '${SampleData.welcomePoints} free points',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
                style: AppText.detail,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        MenuCard(children: aboutAppTiles(context)),
      ],
    );
  }
}

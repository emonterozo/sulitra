import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sulitra/core/database/app_database.dart';
import 'package:sulitra/navigation.dart';
import 'package:sulitra/screens/home_shell.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    // ignore: discarded_futures
    checkOnboarding();
  }

  Future<void> checkOnboarding() async {
    final database = context.read<AppDatabase>();
    final appSettings = await database.appSettingsDao.getSettings();
    final onboardingCompleted = appSettings?.onboardingCompleted ?? false;
    _timer = Timer(const Duration(milliseconds: 1400), () {
      replacePage(context, onboardingCompleted ? const HomeShell() : OnboardingScreen());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepTeal,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppArt('logo/logo_on_dark', width: 184, height: 160),
            const SizedBox(height: 18),
            Text(
              'Sulitra',
              style: AppText.hero.copyWith(
                fontSize: 52,
                height: 1,
                letterSpacing: -2,
                color: AppColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

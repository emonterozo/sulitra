import 'package:material_ui/material_ui.dart';

import 'screens/intro/splash_screen.dart';
import 'theme/app_theme.dart';

class SulitraApp extends StatelessWidget {
  const SulitraApp({super.key, this.home = const SplashScreen()});

  final Widget home;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sulitra',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: home,
      builder: (context, child) {
        return MediaQuery.withClampedTextScaling(maxScaleFactor: 1.3, child: child!);
      },
    );
  }
}

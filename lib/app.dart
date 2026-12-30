import 'package:material_ui/material_ui.dart';

import 'data/app_state.dart';
import 'screens/intro/splash_screen.dart';
import 'theme/app_theme.dart';

class SulitraApp extends StatefulWidget {
  const SulitraApp({super.key, this.home = const SplashScreen(), this.state});

  final Widget home;
  final AppState? state;

  @override
  State<SulitraApp> createState() => _SulitraAppState();
}

class _SulitraAppState extends State<SulitraApp> {
  late final AppState _state = widget.state ?? AppState();
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _state.refreshDay);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    if (widget.state == null) _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      state: _state,
      child: MaterialApp(
        title: 'Sulitra',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: widget.home,
        builder: (context, child) {
          return MediaQuery.withClampedTextScaling(maxScaleFactor: 1.3, child: child!);
        },
      ),
    );
  }
}

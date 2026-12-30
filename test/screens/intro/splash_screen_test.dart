import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sulitra/core/database/app_database.dart';
import 'package:sulitra/screens/home_shell.dart';
import 'package:sulitra/screens/intro/onboarding_screen.dart';
import 'package:sulitra/screens/intro/splash_screen.dart';
import 'package:sulitra/theme/app_colors.dart';
import 'package:sulitra/widgets/app_art.dart';

import '../../helpers/pump_screen.dart';

void main() {
  const splashDuration = Duration(milliseconds: 1400);

  late AppDatabase database;

  setUpAll(loadAppFonts);

  setUp(() => database = createTestDatabase());

  Future<void> saveOnboardingCompleted(bool isCompleted) {
    return database.appSettingsDao.saveSettings(
      AppSettingsCompanion(onboardingCompleted: Value(isCompleted)),
    );
  }

  /// Pumps the splash screen and lets it read the settings, which starts its timer.
  Future<void> pumpSplash(WidgetTester tester) async {
    await pumpScreen(tester, const SplashScreen(), database: database);
    await tester.pump();
  }

  group('SplashScreen', () {
    testWidgets('shows the logo and app name on a deep teal background', (tester) async {
      await pumpSplash(tester);

      expect(find.text('Sulitra'), findsOneWidget);
      expect(tester.widget<AppArt>(find.byType(AppArt)).name, 'logo/logo_on_dark');
      expect(tester.widget<Scaffold>(find.byType(Scaffold)).backgroundColor, AppColors.deepTeal);
    });

    testWidgets('stays visible until the splash duration has passed', (tester) async {
      await pumpSplash(tester);

      await tester.pump(splashDuration - const Duration(milliseconds: 1));
      await tester.pump();
      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.byType(OnboardingScreen), findsNothing);

      await tester.pump(const Duration(milliseconds: 1));
      await tester.pumpAndSettle();
      expect(find.byType(SplashScreen), findsNothing);
      expect(find.byType(OnboardingScreen), findsOneWidget);
    });

    testWidgets('opens onboarding when no settings are saved', (tester) async {
      await pumpSplash(tester);
      await tester.pump(splashDuration);
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingScreen), findsOneWidget);
      expect(find.byType(HomeShell), findsNothing);
    });

    testWidgets('opens onboarding when it is saved as not completed', (tester) async {
      await saveOnboardingCompleted(false);

      await pumpSplash(tester);
      await tester.pump(splashDuration);
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingScreen), findsOneWidget);
      expect(find.byType(HomeShell), findsNothing);
    });

    testWidgets('opens home when onboarding is completed', (tester) async {
      await saveOnboardingCompleted(true);

      await pumpSplash(tester);
      await tester.pump(splashDuration);
      await tester.pumpAndSettle();

      expect(find.byType(HomeShell), findsOneWidget);
      expect(find.byType(OnboardingScreen), findsNothing);
    });

    testWidgets('replaces itself so the user cannot go back to it', (tester) async {
      await pumpSplash(tester);
      await tester.pump(splashDuration);
      await tester.pumpAndSettle();

      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      expect(navigator.canPop(), isFalse);
    });

    testWidgets('cancels its timer when removed early', (tester) async {
      await pumpSplash(tester);

      // The test framework fails the test if a timer is still pending at the end.
      await tester.pumpWidget(const SizedBox());

      expect(tester.takeException(), isNull);
    });
  });
}

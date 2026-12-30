import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sulitra/core/database/app_database.dart';
import 'package:sulitra/screens/home_shell.dart';
import 'package:sulitra/screens/intro/onboarding_screen.dart';
import 'package:sulitra/theme/app_colors.dart';
import 'package:sulitra/widgets/app_art.dart';
import 'package:sulitra/widgets/app_link.dart';

import '../../helpers/pump_screen.dart';

void main() {
  const pages = [
    (
      art: 'art/onboarding_play',
      title: 'Play word puzzles',
      message: 'Connect the letters to find words. Sign up free to earn points.',
    ),
    (
      art: 'art/onboarding_stores',
      title: 'Find partner stores',
      message: 'See stores in your area and what your points can get you.',
    ),
    (
      art: 'art/onboarding_rewards',
      title: 'Get real rewards',
      message: 'Show your QR code at the store, let staff scan it, and enjoy.',
    ),
  ];

  late AppDatabase database;

  setUpAll(loadAppFonts);

  setUp(() => database = createTestDatabase());

  Future<void> pumpOnboarding(WidgetTester tester) async {
    await pumpScreen(tester, const OnboardingScreen(), database: database);
    await tester.pumpAndSettle();
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  Future<void> swipe(WidgetTester tester, double dx) async {
    await tester.fling(find.byType(PageView), Offset(dx, 0), 1000);
    await tester.pumpAndSettle();
  }

  void expectPage(WidgetTester tester, int index) {
    final page = pages[index];
    expect(find.text(page.title), findsOneWidget);
    expect(find.text(page.message), findsOneWidget);
    expect(tester.widget<AppArt>(find.byType(AppArt)).name, page.art);
    expect(find.bySemanticsLabel('Page ${index + 1} of ${pages.length}'), findsOneWidget);
  }

  Future<bool?> readOnboardingCompleted() async {
    return (await database.appSettingsDao.getSettings())?.onboardingCompleted;
  }

  group('OnboardingScreen', () {
    testWidgets('starts on the first page with Next and Skip', (tester) async {
      await pumpOnboarding(tester);

      expectPage(tester, 0);
      expect(find.text('Next'), findsOneWidget);
      expect(find.text('Skip'), findsOneWidget);
      expect(find.text('Start playing'), findsNothing);
    });

    testWidgets('Next goes through every page in order', (tester) async {
      await pumpOnboarding(tester);

      await tapText(tester, 'Next');
      expectPage(tester, 1);

      await tapText(tester, 'Next');
      expectPage(tester, 2);
    });

    testWidgets('swiping moves forward and back', (tester) async {
      await pumpOnboarding(tester);

      await swipe(tester, -300);
      expectPage(tester, 1);

      await swipe(tester, 300);
      expectPage(tester, 0);
    });

    testWidgets('Skip color changes to suit the page art', (tester) async {
      await pumpOnboarding(tester);
      expect(tester.widget<AppLink>(find.byType(AppLink)).color, AppColors.white);

      await tapText(tester, 'Next');
      expect(tester.widget<AppLink>(find.byType(AppLink)).color, AppColors.deepTeal);
    });

    testWidgets('last page shows Start playing and hides Skip', (tester) async {
      await pumpOnboarding(tester);
      await tapText(tester, 'Next');
      await tapText(tester, 'Next');

      expect(find.text('Start playing'), findsOneWidget);
      expect(find.text('Next'), findsNothing);
      expect(find.text('Skip'), findsNothing);
    });

    testWidgets('does not save completion while browsing pages', (tester) async {
      await pumpOnboarding(tester);
      await tapText(tester, 'Next');
      await tapText(tester, 'Next');

      expect(await readOnboardingCompleted(), isNull);
      expect(find.byType(HomeShell), findsNothing);
    });

    testWidgets('Start playing saves completion and opens home', (tester) async {
      await pumpOnboarding(tester);
      await tapText(tester, 'Next');
      await tapText(tester, 'Next');
      await tapText(tester, 'Start playing');

      expect(await readOnboardingCompleted(), isTrue);
      expect(find.byType(HomeShell), findsOneWidget);
      expect(find.byType(OnboardingScreen), findsNothing);
    });

    testWidgets('Skip saves completion and opens home', (tester) async {
      await pumpOnboarding(tester);
      await tapText(tester, 'Skip');

      expect(await readOnboardingCompleted(), isTrue);
      expect(find.byType(HomeShell), findsOneWidget);
      expect(find.byType(OnboardingScreen), findsNothing);
    });

    testWidgets('replaces itself so the user cannot go back to it', (tester) async {
      await pumpOnboarding(tester);
      await tapText(tester, 'Skip');

      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      expect(navigator.canPop(), isFalse);
    });
  });
}

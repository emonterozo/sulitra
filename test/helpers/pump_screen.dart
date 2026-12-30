import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sulitra/app.dart';
import 'package:sulitra/app_state.dart';
import 'package:sulitra/core/database/app_database.dart';
import 'package:sulitra/theme/app_text.dart';

/// Creates an in-memory database that is closed when the test ends.
AppDatabase createTestDatabase() {
  final database = AppDatabase(NativeDatabase.memory());
  addTearDown(database.close);
  return database;
}

/// Loads the app font, because the default test font has different text sizes.
Future<void> loadAppFonts() async {
  final loader = FontLoader(AppText.fontFamily);
  for (final weight in ['Medium', 'Bold', 'ExtraBold']) {
    loader.addFont(rootBundle.load('assets/fonts/PlusJakartaSans-$weight.ttf'));
  }
  await loader.load();
}

/// Pumps [screen] as the home of the app on a phone-sized display.
Future<void> pumpScreen(WidgetTester tester, Widget screen, {required AppDatabase database}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(390, 844);
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    AppStateScope(
      state: AppState(),
      child: Provider<AppDatabase>.value(
        value: database,
        child: SulitraApp(home: screen),
      ),
    ),
  );
}

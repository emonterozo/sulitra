import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sulitra/app_state.dart';
import 'package:sulitra/core/database/app_database.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = AppDatabase();

  runApp(
    AppStateScope(
      state: AppState(),
      child: Provider<AppDatabase>(
        create: (_) => database,
        dispose: (_, db) => db.close(),
        child: SulitraApp(),
      ),
    ),
  );
}

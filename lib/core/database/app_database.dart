import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../daos/app_settings_dao.dart';
import '../daos/guest_progress_dao.dart';
import '../daos/puzzle_progress_dao.dart';
import '../tables/app_settings.dart';
import '../tables/guest_progress.dart';
import '../tables/puzzle_progress.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [AppSettings, GuestProgress, PuzzleProgress],
  daos: [AppSettingsDao, GuestProgressDao, PuzzleProgressDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? driftDatabase(name: 'sulitra'));

  @override
  int get schemaVersion => 1;
}

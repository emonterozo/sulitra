import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../tables/app_settings.dart';

part 'app_settings_dao.g.dart';

@DriftAccessor(tables: [AppSettings])
class AppSettingsDao extends DatabaseAccessor<AppDatabase> with _$AppSettingsDaoMixin {
  AppSettingsDao(super.db);

  static const _rowId = 1;

  Future<AppSetting?> getSettings() => _row.getSingleOrNull();

  Stream<AppSetting?> watchSettings() => _row.watchSingleOrNull();

  Future<void> saveSettings(AppSettingsCompanion settings) async {
    await into(appSettings).insertOnConflictUpdate(settings.copyWith(id: const Value(_rowId)));
  }

  SimpleSelectStatement<$AppSettingsTable, AppSetting> get _row =>
      select(appSettings)..where((t) => t.id.equals(_rowId));
}

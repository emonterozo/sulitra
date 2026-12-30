import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../tables/guest_progress.dart';

part 'guest_progress_dao.g.dart';

@DriftAccessor(tables: [GuestProgress])
class GuestProgressDao extends DatabaseAccessor<AppDatabase> with _$GuestProgressDaoMixin {
  GuestProgressDao(super.db);

  static const _rowId = 1;

  Future<GuestProgressData?> getProgress() => _row.getSingleOrNull();

  Stream<GuestProgressData?> watchProgress() => _row.watchSingleOrNull();

  Future<void> saveProgress(GuestProgressCompanion progress) async {
    await into(guestProgress).insertOnConflictUpdate(progress.copyWith(id: const Value(_rowId)));
  }

  Future<void> clearProgress() async {
    await delete(guestProgress).go();
  }

  SimpleSelectStatement<$GuestProgressTable, GuestProgressData> get _row =>
      select(guestProgress)..where((t) => t.id.equals(_rowId));
}

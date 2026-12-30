import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../tables/puzzle_progress.dart';

part 'puzzle_progress_dao.g.dart';

@DriftAccessor(tables: [PuzzleProgress])
class PuzzleProgressDao extends DatabaseAccessor<AppDatabase> with _$PuzzleProgressDaoMixin {
  PuzzleProgressDao(super.db);

  Future<PuzzleProgressData?> getProgress(String puzzleKey) => _row(puzzleKey).getSingleOrNull();

  Stream<PuzzleProgressData?> watchProgress(String puzzleKey) =>
      _row(puzzleKey).watchSingleOrNull();

  Future<void> saveProgress(String puzzleKey, PuzzleProgressCompanion progress) async {
    await into(puzzleProgress)
        .insertOnConflictUpdate(progress.copyWith(puzzleKey: Value(puzzleKey)));
  }

  Future<void> deleteProgress(String puzzleKey) async {
    await (delete(puzzleProgress)..where((t) => t.puzzleKey.equals(puzzleKey))).go();
  }

  Future<void> clearAll() async {
    await delete(puzzleProgress).go();
  }

  SimpleSelectStatement<$PuzzleProgressTable, PuzzleProgressData> _row(String puzzleKey) =>
      select(puzzleProgress)..where((t) => t.puzzleKey.equals(puzzleKey));
}

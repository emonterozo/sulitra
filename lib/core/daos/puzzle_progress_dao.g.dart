// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'puzzle_progress_dao.dart';

// ignore_for_file: type=lint
mixin _$PuzzleProgressDaoMixin on DatabaseAccessor<AppDatabase> {
  $PuzzleProgressTable get puzzleProgress => attachedDatabase.puzzleProgress;
  PuzzleProgressDaoManager get managers => PuzzleProgressDaoManager(this);
}

class PuzzleProgressDaoManager {
  final _$PuzzleProgressDaoMixin _db;
  PuzzleProgressDaoManager(this._db);
  $$PuzzleProgressTableTableManager get puzzleProgress =>
      $$PuzzleProgressTableTableManager(_db.attachedDatabase, _db.puzzleProgress);
}

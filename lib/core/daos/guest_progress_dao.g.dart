// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guest_progress_dao.dart';

// ignore_for_file: type=lint
mixin _$GuestProgressDaoMixin on DatabaseAccessor<AppDatabase> {
  $GuestProgressTable get guestProgress => attachedDatabase.guestProgress;
  GuestProgressDaoManager get managers => GuestProgressDaoManager(this);
}

class GuestProgressDaoManager {
  final _$GuestProgressDaoMixin _db;
  GuestProgressDaoManager(this._db);
  $$GuestProgressTableTableManager get guestProgress =>
      $$GuestProgressTableTableManager(_db.attachedDatabase, _db.guestProgress);
}

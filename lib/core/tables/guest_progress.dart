import 'package:drift/drift.dart';

@DataClassName('GuestProgressData')
class GuestProgress extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  IntColumn get level => integer().withDefault(const Constant(1))();
  IntColumn get rewardHints => integer().withDefault(const Constant(0))();
  TextColumn get dailyHintUsedOn => text().nullable()();
  IntColumn get streakDays => integer().withDefault(const Constant(0))();
  TextColumn get lastStreakDay => text().nullable()();
  IntColumn get bonusWordCount => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

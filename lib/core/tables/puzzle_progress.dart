import 'dart:convert';

import 'package:drift/drift.dart';

@DataClassName('PuzzleProgressData')
class PuzzleProgress extends Table {
  TextColumn get puzzleKey => text()();
  TextColumn get foundWords =>
      text().map(const StringListConverter()).withDefault(const Constant('[]'))();
  TextColumn get bonusWords =>
      text().map(const StringListConverter()).withDefault(const Constant('[]'))();
  TextColumn get hintedCells =>
      text().map(const StringListConverter()).withDefault(const Constant('[]'))();

  @override
  Set<Column> get primaryKey => {puzzleKey};
}

class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) => (jsonDecode(fromDb) as List).cast<String>();

  @override
  String toSql(List<String> value) => jsonEncode(value);
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AppSettingsTable extends AppSettings with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _onboardingCompletedMeta = const VerificationMeta(
    'onboardingCompleted',
  );
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
    'onboarding_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, onboardingCompleted];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
        _onboardingCompletedMeta,
        onboardingCompleted.isAcceptableOrUnknown(
          data['onboarding_completed']!,
          _onboardingCompletedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      onboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_completed'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final int id;
  final bool onboardingCompleted;
  const AppSetting({required this.id, required this.onboardingCompleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(id: Value(id), onboardingCompleted: Value(onboardingCompleted));
  }

  factory AppSetting.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      onboardingCompleted: serializer.fromJson<bool>(json['onboardingCompleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
    };
  }

  AppSetting copyWith({int? id, bool? onboardingCompleted}) => AppSetting(
    id: id ?? this.id,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('onboardingCompleted: $onboardingCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, onboardingCompleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.onboardingCompleted == this.onboardingCompleted);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<bool> onboardingCompleted;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
  });
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<bool>? onboardingCompleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (onboardingCompleted != null) 'onboarding_completed': onboardingCompleted,
    });
  }

  AppSettingsCompanion copyWith({Value<int>? id, Value<bool>? onboardingCompleted}) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('onboardingCompleted: $onboardingCompleted')
          ..write(')'))
        .toString();
  }
}

class $GuestProgressTable extends GuestProgress
    with TableInfo<$GuestProgressTable, GuestProgressData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GuestProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _rewardHintsMeta = const VerificationMeta('rewardHints');
  @override
  late final GeneratedColumn<int> rewardHints = GeneratedColumn<int>(
    'reward_hints',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dailyHintUsedOnMeta = const VerificationMeta('dailyHintUsedOn');
  @override
  late final GeneratedColumn<String> dailyHintUsedOn = GeneratedColumn<String>(
    'daily_hint_used_on',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _streakDaysMeta = const VerificationMeta('streakDays');
  @override
  late final GeneratedColumn<int> streakDays = GeneratedColumn<int>(
    'streak_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastStreakDayMeta = const VerificationMeta('lastStreakDay');
  @override
  late final GeneratedColumn<String> lastStreakDay = GeneratedColumn<String>(
    'last_streak_day',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bonusWordCountMeta = const VerificationMeta('bonusWordCount');
  @override
  late final GeneratedColumn<int> bonusWordCount = GeneratedColumn<int>(
    'bonus_word_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    level,
    rewardHints,
    dailyHintUsedOn,
    streakDays,
    lastStreakDay,
    bonusWordCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'guest_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<GuestProgressData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('level')) {
      context.handle(_levelMeta, level.isAcceptableOrUnknown(data['level']!, _levelMeta));
    }
    if (data.containsKey('reward_hints')) {
      context.handle(
        _rewardHintsMeta,
        rewardHints.isAcceptableOrUnknown(data['reward_hints']!, _rewardHintsMeta),
      );
    }
    if (data.containsKey('daily_hint_used_on')) {
      context.handle(
        _dailyHintUsedOnMeta,
        dailyHintUsedOn.isAcceptableOrUnknown(data['daily_hint_used_on']!, _dailyHintUsedOnMeta),
      );
    }
    if (data.containsKey('streak_days')) {
      context.handle(
        _streakDaysMeta,
        streakDays.isAcceptableOrUnknown(data['streak_days']!, _streakDaysMeta),
      );
    }
    if (data.containsKey('last_streak_day')) {
      context.handle(
        _lastStreakDayMeta,
        lastStreakDay.isAcceptableOrUnknown(data['last_streak_day']!, _lastStreakDayMeta),
      );
    }
    if (data.containsKey('bonus_word_count')) {
      context.handle(
        _bonusWordCountMeta,
        bonusWordCount.isAcceptableOrUnknown(data['bonus_word_count']!, _bonusWordCountMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GuestProgressData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GuestProgressData(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      level: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}level'])!,
      rewardHints: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reward_hints'],
      )!,
      dailyHintUsedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}daily_hint_used_on'],
      ),
      streakDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}streak_days'],
      )!,
      lastStreakDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_streak_day'],
      ),
      bonusWordCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bonus_word_count'],
      )!,
    );
  }

  @override
  $GuestProgressTable createAlias(String alias) {
    return $GuestProgressTable(attachedDatabase, alias);
  }
}

class GuestProgressData extends DataClass implements Insertable<GuestProgressData> {
  final int id;
  final int level;
  final int rewardHints;
  final String? dailyHintUsedOn;
  final int streakDays;
  final String? lastStreakDay;
  final int bonusWordCount;
  const GuestProgressData({
    required this.id,
    required this.level,
    required this.rewardHints,
    this.dailyHintUsedOn,
    required this.streakDays,
    this.lastStreakDay,
    required this.bonusWordCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['level'] = Variable<int>(level);
    map['reward_hints'] = Variable<int>(rewardHints);
    if (!nullToAbsent || dailyHintUsedOn != null) {
      map['daily_hint_used_on'] = Variable<String>(dailyHintUsedOn);
    }
    map['streak_days'] = Variable<int>(streakDays);
    if (!nullToAbsent || lastStreakDay != null) {
      map['last_streak_day'] = Variable<String>(lastStreakDay);
    }
    map['bonus_word_count'] = Variable<int>(bonusWordCount);
    return map;
  }

  GuestProgressCompanion toCompanion(bool nullToAbsent) {
    return GuestProgressCompanion(
      id: Value(id),
      level: Value(level),
      rewardHints: Value(rewardHints),
      dailyHintUsedOn: dailyHintUsedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyHintUsedOn),
      streakDays: Value(streakDays),
      lastStreakDay: lastStreakDay == null && nullToAbsent
          ? const Value.absent()
          : Value(lastStreakDay),
      bonusWordCount: Value(bonusWordCount),
    );
  }

  factory GuestProgressData.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GuestProgressData(
      id: serializer.fromJson<int>(json['id']),
      level: serializer.fromJson<int>(json['level']),
      rewardHints: serializer.fromJson<int>(json['rewardHints']),
      dailyHintUsedOn: serializer.fromJson<String?>(json['dailyHintUsedOn']),
      streakDays: serializer.fromJson<int>(json['streakDays']),
      lastStreakDay: serializer.fromJson<String?>(json['lastStreakDay']),
      bonusWordCount: serializer.fromJson<int>(json['bonusWordCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'level': serializer.toJson<int>(level),
      'rewardHints': serializer.toJson<int>(rewardHints),
      'dailyHintUsedOn': serializer.toJson<String?>(dailyHintUsedOn),
      'streakDays': serializer.toJson<int>(streakDays),
      'lastStreakDay': serializer.toJson<String?>(lastStreakDay),
      'bonusWordCount': serializer.toJson<int>(bonusWordCount),
    };
  }

  GuestProgressData copyWith({
    int? id,
    int? level,
    int? rewardHints,
    Value<String?> dailyHintUsedOn = const Value.absent(),
    int? streakDays,
    Value<String?> lastStreakDay = const Value.absent(),
    int? bonusWordCount,
  }) => GuestProgressData(
    id: id ?? this.id,
    level: level ?? this.level,
    rewardHints: rewardHints ?? this.rewardHints,
    dailyHintUsedOn: dailyHintUsedOn.present ? dailyHintUsedOn.value : this.dailyHintUsedOn,
    streakDays: streakDays ?? this.streakDays,
    lastStreakDay: lastStreakDay.present ? lastStreakDay.value : this.lastStreakDay,
    bonusWordCount: bonusWordCount ?? this.bonusWordCount,
  );
  GuestProgressData copyWithCompanion(GuestProgressCompanion data) {
    return GuestProgressData(
      id: data.id.present ? data.id.value : this.id,
      level: data.level.present ? data.level.value : this.level,
      rewardHints: data.rewardHints.present ? data.rewardHints.value : this.rewardHints,
      dailyHintUsedOn: data.dailyHintUsedOn.present
          ? data.dailyHintUsedOn.value
          : this.dailyHintUsedOn,
      streakDays: data.streakDays.present ? data.streakDays.value : this.streakDays,
      lastStreakDay: data.lastStreakDay.present ? data.lastStreakDay.value : this.lastStreakDay,
      bonusWordCount: data.bonusWordCount.present ? data.bonusWordCount.value : this.bonusWordCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GuestProgressData(')
          ..write('id: $id, ')
          ..write('level: $level, ')
          ..write('rewardHints: $rewardHints, ')
          ..write('dailyHintUsedOn: $dailyHintUsedOn, ')
          ..write('streakDays: $streakDays, ')
          ..write('lastStreakDay: $lastStreakDay, ')
          ..write('bonusWordCount: $bonusWordCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    level,
    rewardHints,
    dailyHintUsedOn,
    streakDays,
    lastStreakDay,
    bonusWordCount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GuestProgressData &&
          other.id == this.id &&
          other.level == this.level &&
          other.rewardHints == this.rewardHints &&
          other.dailyHintUsedOn == this.dailyHintUsedOn &&
          other.streakDays == this.streakDays &&
          other.lastStreakDay == this.lastStreakDay &&
          other.bonusWordCount == this.bonusWordCount);
}

class GuestProgressCompanion extends UpdateCompanion<GuestProgressData> {
  final Value<int> id;
  final Value<int> level;
  final Value<int> rewardHints;
  final Value<String?> dailyHintUsedOn;
  final Value<int> streakDays;
  final Value<String?> lastStreakDay;
  final Value<int> bonusWordCount;
  const GuestProgressCompanion({
    this.id = const Value.absent(),
    this.level = const Value.absent(),
    this.rewardHints = const Value.absent(),
    this.dailyHintUsedOn = const Value.absent(),
    this.streakDays = const Value.absent(),
    this.lastStreakDay = const Value.absent(),
    this.bonusWordCount = const Value.absent(),
  });
  GuestProgressCompanion.insert({
    this.id = const Value.absent(),
    this.level = const Value.absent(),
    this.rewardHints = const Value.absent(),
    this.dailyHintUsedOn = const Value.absent(),
    this.streakDays = const Value.absent(),
    this.lastStreakDay = const Value.absent(),
    this.bonusWordCount = const Value.absent(),
  });
  static Insertable<GuestProgressData> custom({
    Expression<int>? id,
    Expression<int>? level,
    Expression<int>? rewardHints,
    Expression<String>? dailyHintUsedOn,
    Expression<int>? streakDays,
    Expression<String>? lastStreakDay,
    Expression<int>? bonusWordCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (level != null) 'level': level,
      if (rewardHints != null) 'reward_hints': rewardHints,
      if (dailyHintUsedOn != null) 'daily_hint_used_on': dailyHintUsedOn,
      if (streakDays != null) 'streak_days': streakDays,
      if (lastStreakDay != null) 'last_streak_day': lastStreakDay,
      if (bonusWordCount != null) 'bonus_word_count': bonusWordCount,
    });
  }

  GuestProgressCompanion copyWith({
    Value<int>? id,
    Value<int>? level,
    Value<int>? rewardHints,
    Value<String?>? dailyHintUsedOn,
    Value<int>? streakDays,
    Value<String?>? lastStreakDay,
    Value<int>? bonusWordCount,
  }) {
    return GuestProgressCompanion(
      id: id ?? this.id,
      level: level ?? this.level,
      rewardHints: rewardHints ?? this.rewardHints,
      dailyHintUsedOn: dailyHintUsedOn ?? this.dailyHintUsedOn,
      streakDays: streakDays ?? this.streakDays,
      lastStreakDay: lastStreakDay ?? this.lastStreakDay,
      bonusWordCount: bonusWordCount ?? this.bonusWordCount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (rewardHints.present) {
      map['reward_hints'] = Variable<int>(rewardHints.value);
    }
    if (dailyHintUsedOn.present) {
      map['daily_hint_used_on'] = Variable<String>(dailyHintUsedOn.value);
    }
    if (streakDays.present) {
      map['streak_days'] = Variable<int>(streakDays.value);
    }
    if (lastStreakDay.present) {
      map['last_streak_day'] = Variable<String>(lastStreakDay.value);
    }
    if (bonusWordCount.present) {
      map['bonus_word_count'] = Variable<int>(bonusWordCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GuestProgressCompanion(')
          ..write('id: $id, ')
          ..write('level: $level, ')
          ..write('rewardHints: $rewardHints, ')
          ..write('dailyHintUsedOn: $dailyHintUsedOn, ')
          ..write('streakDays: $streakDays, ')
          ..write('lastStreakDay: $lastStreakDay, ')
          ..write('bonusWordCount: $bonusWordCount')
          ..write(')'))
        .toString();
  }
}

class $PuzzleProgressTable extends PuzzleProgress
    with TableInfo<$PuzzleProgressTable, PuzzleProgressData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PuzzleProgressTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _puzzleKeyMeta = const VerificationMeta('puzzleKey');
  @override
  late final GeneratedColumn<String> puzzleKey = GeneratedColumn<String>(
    'puzzle_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> foundWords =
      GeneratedColumn<String>(
        'found_words',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($PuzzleProgressTable.$converterfoundWords);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> bonusWords =
      GeneratedColumn<String>(
        'bonus_words',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($PuzzleProgressTable.$converterbonusWords);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> hintedCells =
      GeneratedColumn<String>(
        'hinted_cells',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($PuzzleProgressTable.$converterhintedCells);
  @override
  List<GeneratedColumn> get $columns => [puzzleKey, foundWords, bonusWords, hintedCells];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'puzzle_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<PuzzleProgressData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('puzzle_key')) {
      context.handle(
        _puzzleKeyMeta,
        puzzleKey.isAcceptableOrUnknown(data['puzzle_key']!, _puzzleKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_puzzleKeyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {puzzleKey};
  @override
  PuzzleProgressData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PuzzleProgressData(
      puzzleKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}puzzle_key'],
      )!,
      foundWords: $PuzzleProgressTable.$converterfoundWords.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}found_words'],
        )!,
      ),
      bonusWords: $PuzzleProgressTable.$converterbonusWords.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}bonus_words'],
        )!,
      ),
      hintedCells: $PuzzleProgressTable.$converterhintedCells.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}hinted_cells'],
        )!,
      ),
    );
  }

  @override
  $PuzzleProgressTable createAlias(String alias) {
    return $PuzzleProgressTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterfoundWords = const StringListConverter();
  static TypeConverter<List<String>, String> $converterbonusWords = const StringListConverter();
  static TypeConverter<List<String>, String> $converterhintedCells = const StringListConverter();
}

class PuzzleProgressData extends DataClass implements Insertable<PuzzleProgressData> {
  final String puzzleKey;
  final List<String> foundWords;
  final List<String> bonusWords;
  final List<String> hintedCells;
  const PuzzleProgressData({
    required this.puzzleKey,
    required this.foundWords,
    required this.bonusWords,
    required this.hintedCells,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['puzzle_key'] = Variable<String>(puzzleKey);
    {
      map['found_words'] = Variable<String>(
        $PuzzleProgressTable.$converterfoundWords.toSql(foundWords),
      );
    }
    {
      map['bonus_words'] = Variable<String>(
        $PuzzleProgressTable.$converterbonusWords.toSql(bonusWords),
      );
    }
    {
      map['hinted_cells'] = Variable<String>(
        $PuzzleProgressTable.$converterhintedCells.toSql(hintedCells),
      );
    }
    return map;
  }

  PuzzleProgressCompanion toCompanion(bool nullToAbsent) {
    return PuzzleProgressCompanion(
      puzzleKey: Value(puzzleKey),
      foundWords: Value(foundWords),
      bonusWords: Value(bonusWords),
      hintedCells: Value(hintedCells),
    );
  }

  factory PuzzleProgressData.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PuzzleProgressData(
      puzzleKey: serializer.fromJson<String>(json['puzzleKey']),
      foundWords: serializer.fromJson<List<String>>(json['foundWords']),
      bonusWords: serializer.fromJson<List<String>>(json['bonusWords']),
      hintedCells: serializer.fromJson<List<String>>(json['hintedCells']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'puzzleKey': serializer.toJson<String>(puzzleKey),
      'foundWords': serializer.toJson<List<String>>(foundWords),
      'bonusWords': serializer.toJson<List<String>>(bonusWords),
      'hintedCells': serializer.toJson<List<String>>(hintedCells),
    };
  }

  PuzzleProgressData copyWith({
    String? puzzleKey,
    List<String>? foundWords,
    List<String>? bonusWords,
    List<String>? hintedCells,
  }) => PuzzleProgressData(
    puzzleKey: puzzleKey ?? this.puzzleKey,
    foundWords: foundWords ?? this.foundWords,
    bonusWords: bonusWords ?? this.bonusWords,
    hintedCells: hintedCells ?? this.hintedCells,
  );
  PuzzleProgressData copyWithCompanion(PuzzleProgressCompanion data) {
    return PuzzleProgressData(
      puzzleKey: data.puzzleKey.present ? data.puzzleKey.value : this.puzzleKey,
      foundWords: data.foundWords.present ? data.foundWords.value : this.foundWords,
      bonusWords: data.bonusWords.present ? data.bonusWords.value : this.bonusWords,
      hintedCells: data.hintedCells.present ? data.hintedCells.value : this.hintedCells,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PuzzleProgressData(')
          ..write('puzzleKey: $puzzleKey, ')
          ..write('foundWords: $foundWords, ')
          ..write('bonusWords: $bonusWords, ')
          ..write('hintedCells: $hintedCells')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(puzzleKey, foundWords, bonusWords, hintedCells);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PuzzleProgressData &&
          other.puzzleKey == this.puzzleKey &&
          other.foundWords == this.foundWords &&
          other.bonusWords == this.bonusWords &&
          other.hintedCells == this.hintedCells);
}

class PuzzleProgressCompanion extends UpdateCompanion<PuzzleProgressData> {
  final Value<String> puzzleKey;
  final Value<List<String>> foundWords;
  final Value<List<String>> bonusWords;
  final Value<List<String>> hintedCells;
  final Value<int> rowid;
  const PuzzleProgressCompanion({
    this.puzzleKey = const Value.absent(),
    this.foundWords = const Value.absent(),
    this.bonusWords = const Value.absent(),
    this.hintedCells = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PuzzleProgressCompanion.insert({
    required String puzzleKey,
    this.foundWords = const Value.absent(),
    this.bonusWords = const Value.absent(),
    this.hintedCells = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : puzzleKey = Value(puzzleKey);
  static Insertable<PuzzleProgressData> custom({
    Expression<String>? puzzleKey,
    Expression<String>? foundWords,
    Expression<String>? bonusWords,
    Expression<String>? hintedCells,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (puzzleKey != null) 'puzzle_key': puzzleKey,
      if (foundWords != null) 'found_words': foundWords,
      if (bonusWords != null) 'bonus_words': bonusWords,
      if (hintedCells != null) 'hinted_cells': hintedCells,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PuzzleProgressCompanion copyWith({
    Value<String>? puzzleKey,
    Value<List<String>>? foundWords,
    Value<List<String>>? bonusWords,
    Value<List<String>>? hintedCells,
    Value<int>? rowid,
  }) {
    return PuzzleProgressCompanion(
      puzzleKey: puzzleKey ?? this.puzzleKey,
      foundWords: foundWords ?? this.foundWords,
      bonusWords: bonusWords ?? this.bonusWords,
      hintedCells: hintedCells ?? this.hintedCells,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (puzzleKey.present) {
      map['puzzle_key'] = Variable<String>(puzzleKey.value);
    }
    if (foundWords.present) {
      map['found_words'] = Variable<String>(
        $PuzzleProgressTable.$converterfoundWords.toSql(foundWords.value),
      );
    }
    if (bonusWords.present) {
      map['bonus_words'] = Variable<String>(
        $PuzzleProgressTable.$converterbonusWords.toSql(bonusWords.value),
      );
    }
    if (hintedCells.present) {
      map['hinted_cells'] = Variable<String>(
        $PuzzleProgressTable.$converterhintedCells.toSql(hintedCells.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PuzzleProgressCompanion(')
          ..write('puzzleKey: $puzzleKey, ')
          ..write('foundWords: $foundWords, ')
          ..write('bonusWords: $bonusWords, ')
          ..write('hintedCells: $hintedCells, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $GuestProgressTable guestProgress = $GuestProgressTable(this);
  late final $PuzzleProgressTable puzzleProgress = $PuzzleProgressTable(this);
  late final AppSettingsDao appSettingsDao = AppSettingsDao(this as AppDatabase);
  late final GuestProgressDao guestProgressDao = GuestProgressDao(this as AppDatabase);
  late final PuzzleProgressDao puzzleProgressDao = PuzzleProgressDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [appSettings, guestProgress, puzzleProgress];
}

typedef $$AppSettingsTableCreateCompanionBuilder = AppSettingsCompanion Function({
  Value<int> id,
  Value<bool> onboardingCompleted,
});
typedef $$AppSettingsTableUpdateCompanionBuilder = AppSettingsCompanion Function({
  Value<int> id,
  Value<bool> onboardingCompleted,
});

class $$AppSettingsTableFilterComposer extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get onboardingCompleted =>
      $composableBuilder(column: $table.onboardingCompleted, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (AppSetting, BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<bool> onboardingCompleted = const Value.absent(),
          }) => AppSettingsCompanion(id: id, onboardingCompleted: onboardingCompleted),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<bool> onboardingCompleted = const Value.absent(),
          }) => AppSettingsCompanion.insert(id: id, onboardingCompleted: onboardingCompleted),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSetting>(table),
                  BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (AppSetting, BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$GuestProgressTableCreateCompanionBuilder = GuestProgressCompanion Function({
  Value<int> id,
  Value<int> level,
  Value<int> rewardHints,
  Value<String?> dailyHintUsedOn,
  Value<int> streakDays,
  Value<String?> lastStreakDay,
  Value<int> bonusWordCount,
});
typedef $$GuestProgressTableUpdateCompanionBuilder = GuestProgressCompanion Function({
  Value<int> id,
  Value<int> level,
  Value<int> rewardHints,
  Value<String?> dailyHintUsedOn,
  Value<int> streakDays,
  Value<String?> lastStreakDay,
  Value<int> bonusWordCount,
});

class $$GuestProgressTableFilterComposer extends Composer<_$AppDatabase, $GuestProgressTable> {
  $$GuestProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get rewardHints =>
      $composableBuilder(column: $table.rewardHints, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dailyHintUsedOn => $composableBuilder(
    column: $table.dailyHintUsedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streakDays =>
      $composableBuilder(column: $table.streakDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastStreakDay =>
      $composableBuilder(column: $table.lastStreakDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get bonusWordCount =>
      $composableBuilder(column: $table.bonusWordCount, builder: (column) => ColumnFilters(column));
}

class $$GuestProgressTableOrderingComposer extends Composer<_$AppDatabase, $GuestProgressTable> {
  $$GuestProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get rewardHints =>
      $composableBuilder(column: $table.rewardHints, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dailyHintUsedOn => $composableBuilder(
    column: $table.dailyHintUsedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streakDays =>
      $composableBuilder(column: $table.streakDays, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastStreakDay => $composableBuilder(
    column: $table.lastStreakDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bonusWordCount => $composableBuilder(
    column: $table.bonusWordCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GuestProgressTableAnnotationComposer extends Composer<_$AppDatabase, $GuestProgressTable> {
  $$GuestProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<int> get rewardHints =>
      $composableBuilder(column: $table.rewardHints, builder: (column) => column);

  GeneratedColumn<String> get dailyHintUsedOn =>
      $composableBuilder(column: $table.dailyHintUsedOn, builder: (column) => column);

  GeneratedColumn<int> get streakDays =>
      $composableBuilder(column: $table.streakDays, builder: (column) => column);

  GeneratedColumn<String> get lastStreakDay =>
      $composableBuilder(column: $table.lastStreakDay, builder: (column) => column);

  GeneratedColumn<int> get bonusWordCount =>
      $composableBuilder(column: $table.bonusWordCount, builder: (column) => column);
}

class $$GuestProgressTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GuestProgressTable,
          GuestProgressData,
          $$GuestProgressTableFilterComposer,
          $$GuestProgressTableOrderingComposer,
          $$GuestProgressTableAnnotationComposer,
          $$GuestProgressTableCreateCompanionBuilder,
          $$GuestProgressTableUpdateCompanionBuilder,
          (
            GuestProgressData,
            BaseReferences<_$AppDatabase, $GuestProgressTable, GuestProgressData>,
          ),
          GuestProgressData,
          PrefetchHooks Function()
        > {
  $$GuestProgressTableTableManager(_$AppDatabase db, $GuestProgressTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$GuestProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GuestProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GuestProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<int> rewardHints = const Value.absent(),
                Value<String?> dailyHintUsedOn = const Value.absent(),
                Value<int> streakDays = const Value.absent(),
                Value<String?> lastStreakDay = const Value.absent(),
                Value<int> bonusWordCount = const Value.absent(),
              }) => GuestProgressCompanion(
                id: id,
                level: level,
                rewardHints: rewardHints,
                dailyHintUsedOn: dailyHintUsedOn,
                streakDays: streakDays,
                lastStreakDay: lastStreakDay,
                bonusWordCount: bonusWordCount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<int> rewardHints = const Value.absent(),
                Value<String?> dailyHintUsedOn = const Value.absent(),
                Value<int> streakDays = const Value.absent(),
                Value<String?> lastStreakDay = const Value.absent(),
                Value<int> bonusWordCount = const Value.absent(),
              }) => GuestProgressCompanion.insert(
                id: id,
                level: level,
                rewardHints: rewardHints,
                dailyHintUsedOn: dailyHintUsedOn,
                streakDays: streakDays,
                lastStreakDay: lastStreakDay,
                bonusWordCount: bonusWordCount,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GuestProgressTable, GuestProgressData>(table),
                  BaseReferences<_$AppDatabase, $GuestProgressTable, GuestProgressData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GuestProgressTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GuestProgressTable,
      GuestProgressData,
      $$GuestProgressTableFilterComposer,
      $$GuestProgressTableOrderingComposer,
      $$GuestProgressTableAnnotationComposer,
      $$GuestProgressTableCreateCompanionBuilder,
      $$GuestProgressTableUpdateCompanionBuilder,
      (GuestProgressData, BaseReferences<_$AppDatabase, $GuestProgressTable, GuestProgressData>),
      GuestProgressData,
      PrefetchHooks Function()
    >;
typedef $$PuzzleProgressTableCreateCompanionBuilder = PuzzleProgressCompanion Function({
  required String puzzleKey,
  Value<List<String>> foundWords,
  Value<List<String>> bonusWords,
  Value<List<String>> hintedCells,
  Value<int> rowid,
});
typedef $$PuzzleProgressTableUpdateCompanionBuilder = PuzzleProgressCompanion Function({
  Value<String> puzzleKey,
  Value<List<String>> foundWords,
  Value<List<String>> bonusWords,
  Value<List<String>> hintedCells,
  Value<int> rowid,
});

class $$PuzzleProgressTableFilterComposer extends Composer<_$AppDatabase, $PuzzleProgressTable> {
  $$PuzzleProgressTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get puzzleKey =>
      $composableBuilder(column: $table.puzzleKey, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get foundWords =>
      $composableBuilder(
        column: $table.foundWords,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get bonusWords =>
      $composableBuilder(
        column: $table.bonusWords,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get hintedCells =>
      $composableBuilder(
        column: $table.hintedCells,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$PuzzleProgressTableOrderingComposer extends Composer<_$AppDatabase, $PuzzleProgressTable> {
  $$PuzzleProgressTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get puzzleKey =>
      $composableBuilder(column: $table.puzzleKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get foundWords =>
      $composableBuilder(column: $table.foundWords, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bonusWords =>
      $composableBuilder(column: $table.bonusWords, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get hintedCells =>
      $composableBuilder(column: $table.hintedCells, builder: (column) => ColumnOrderings(column));
}

class $$PuzzleProgressTableAnnotationComposer
    extends Composer<_$AppDatabase, $PuzzleProgressTable> {
  $$PuzzleProgressTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get puzzleKey =>
      $composableBuilder(column: $table.puzzleKey, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get foundWords =>
      $composableBuilder(column: $table.foundWords, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get bonusWords =>
      $composableBuilder(column: $table.bonusWords, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get hintedCells =>
      $composableBuilder(column: $table.hintedCells, builder: (column) => column);
}

class $$PuzzleProgressTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PuzzleProgressTable,
          PuzzleProgressData,
          $$PuzzleProgressTableFilterComposer,
          $$PuzzleProgressTableOrderingComposer,
          $$PuzzleProgressTableAnnotationComposer,
          $$PuzzleProgressTableCreateCompanionBuilder,
          $$PuzzleProgressTableUpdateCompanionBuilder,
          (
            PuzzleProgressData,
            BaseReferences<_$AppDatabase, $PuzzleProgressTable, PuzzleProgressData>,
          ),
          PuzzleProgressData,
          PrefetchHooks Function()
        > {
  $$PuzzleProgressTableTableManager(_$AppDatabase db, $PuzzleProgressTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PuzzleProgressTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PuzzleProgressTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PuzzleProgressTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> puzzleKey = const Value.absent(),
                Value<List<String>> foundWords = const Value.absent(),
                Value<List<String>> bonusWords = const Value.absent(),
                Value<List<String>> hintedCells = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PuzzleProgressCompanion(
                puzzleKey: puzzleKey,
                foundWords: foundWords,
                bonusWords: bonusWords,
                hintedCells: hintedCells,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String puzzleKey,
                Value<List<String>> foundWords = const Value.absent(),
                Value<List<String>> bonusWords = const Value.absent(),
                Value<List<String>> hintedCells = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PuzzleProgressCompanion.insert(
                puzzleKey: puzzleKey,
                foundWords: foundWords,
                bonusWords: bonusWords,
                hintedCells: hintedCells,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PuzzleProgressTable, PuzzleProgressData>(table),
                  BaseReferences<_$AppDatabase, $PuzzleProgressTable, PuzzleProgressData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PuzzleProgressTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PuzzleProgressTable,
      PuzzleProgressData,
      $$PuzzleProgressTableFilterComposer,
      $$PuzzleProgressTableOrderingComposer,
      $$PuzzleProgressTableAnnotationComposer,
      $$PuzzleProgressTableCreateCompanionBuilder,
      $$PuzzleProgressTableUpdateCompanionBuilder,
      (PuzzleProgressData, BaseReferences<_$AppDatabase, $PuzzleProgressTable, PuzzleProgressData>),
      PuzzleProgressData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$GuestProgressTableTableManager get guestProgress =>
      $$GuestProgressTableTableManager(_db, _db.guestProgress);
  $$PuzzleProgressTableTableManager get puzzleProgress =>
      $$PuzzleProgressTableTableManager(_db, _db.puzzleProgress);
}

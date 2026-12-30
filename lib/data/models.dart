String formatNumber(int value) {
  return value.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+$)'), (_) => ',');
}

enum AppTab { play, stores, account }

enum StoreCategory {
  food('Food'),
  drinks('Drinks'),
  beauty('Beauty'),
  shops('Shops'),
  services('Services');

  const StoreCategory(this.label);

  final String label;
}

enum RewardStatus {
  ready('Ready'),
  used('Used'),
  expired('Expired');

  const RewardStatus(this.label);

  final String label;
}

enum NotificationTarget { play, stores, myRewards }

enum RewardAvailability { ready, notEnoughPoints, claimed, noneLeft }

enum PromoStatus { ready, locked, claimed, used, noneLeft }

class Reward {
  const Reward({
    required this.name,
    required this.points,
    this.monthlyStock = 0,
    this.minSpend,
    this.maxDiscount,
  });

  static const highestRegularPoints = 1200;

  final String name;
  final int points;
  final int monthlyStock;
  final int? minSpend;
  final int? maxDiscount;

  int get daysBetweenClaims => points > highestRegularPoints ? 30 : 7;

  String? get condition => minSpend == null ? null : 'Spend ₱$minSpend, save up to ₱$maxDiscount';
}

class Promo extends Reward {
  const Promo({
    required super.name,
    required this.reason,
    required this.endDate,
    required this.total,
    required int left,
  }) : super(points: 0, monthlyStock: left);

  final String reason;
  final String endDate;
  final int total;
}

class StorePhoto {
  const StorePhoto({required this.name, required this.asset});

  final String name;
  final String asset;
}

class Amenity {
  const Amenity({required this.icon, required this.label});

  final String icon;
  final String label;
}

class DayHours {
  const DayHours(this.opens, this.closes);

  final int opens;
  final int closes;

  String get label => '${_format(opens)} to ${_format(closes)}';

  String get closingLabel => _format(closes);

  String get openingLabel => _format(opens);

  bool isOpenAt(DateTime time) => time.hour >= opens && time.hour < closes;

  static String _format(int hour) {
    final period = hour < 12 ? 'AM' : 'PM';
    final value = hour % 12 == 0 ? 12 : hour % 12;
    return '$value $period';
  }
}

class MapPoint {
  const MapPoint(this.x, this.y);

  final double x;
  final double y;
}

class Store {
  const Store({
    required this.name,
    required this.category,
    required this.about,
    required this.distance,
    required this.rewards,
    required this.photos,
    required this.amenities,
    required this.hours,
    required this.mobile,
    required this.landline,
    required this.email,
    required this.address,
    this.mapPoint,
    this.closedNote,
    this.promo,
  });

  final String name;
  final StoreCategory category;
  final String about;
  final String distance;
  final List<Reward> rewards;
  final List<StorePhoto> photos;
  final List<Amenity> amenities;
  final List<DayHours> hours;
  final String mobile;
  final String landline;
  final String email;
  final String address;
  final MapPoint? mapPoint;
  final String? closedNote;
  final Promo? promo;

  String get letter => name[0];

  Reward get mainReward => rewards.first;

  bool matches(String query) {
    final text = '$name ${category.label} ${mainReward.name}'.toLowerCase();
    return text.contains(query.trim().toLowerCase());
  }
}

class ClaimedReward {
  const ClaimedReward({
    required this.reward,
    required this.storeName,
    required this.code,
    required this.status,
    required this.date,
  });

  final Reward reward;
  final String storeName;
  final String code;
  final RewardStatus status;
  final String date;

  bool get isPromo => reward is Promo;

  String get qrData => 'SULITRA-$code';

  String get dateLabel => switch (status) {
    RewardStatus.ready => 'Use by $date',
    RewardStatus.used => 'Used on $date',
    RewardStatus.expired => 'Expired on $date',
  };

  ClaimedReward copyWith({RewardStatus? status, String? date}) {
    return ClaimedReward(
      reward: reward,
      storeName: storeName,
      code: code,
      status: status ?? this.status,
      date: date ?? this.date,
    );
  }
}

class PointsEntry {
  const PointsEntry({required this.title, required this.detail, required this.points});

  final String title;
  final String detail;
  final int points;
}

class AppNotification {
  const AppNotification({
    required this.title,
    required this.message,
    required this.time,
    required this.target,
    this.isNew = false,
  });

  final String title;
  final String message;
  final String time;
  final NotificationTarget target;
  final bool isNew;

  AppNotification asRead() {
    return AppNotification(title: title, message: message, time: time, target: target);
  }
}

class HelpTopic {
  const HelpTopic({required this.question, required this.answer});

  final String question;
  final String answer;
}

class NotificationOption {
  const NotificationOption({required this.name, required this.detail});

  final String name;
  final String detail;
}

class Avatar {
  const Avatar({required this.name, required this.asset});

  final String name;
  final String asset;
}

class WordPlacement {
  const WordPlacement(this.word, {required this.row, required this.column, required this.isAcross});

  final String word;
  final int row;
  final int column;
  final bool isAcross;

  List<GridCell> get cells => [
    for (var i = 0; i < word.length; i++)
      (row: isAcross ? row : row + i, column: isAcross ? column + i : column),
  ];
}

typedef GridCell = ({int row, int column});

class Puzzle {
  const Puzzle({
    required this.letters,
    required this.words,
    required this.rows,
    required this.columns,
    this.bonusWords = const {},
    this.foundAtStart = const {},
  });

  final List<String> letters;
  final List<WordPlacement> words;
  final int rows;
  final int columns;
  final Set<String> bonusWords;
  final Set<String> foundAtStart;
}

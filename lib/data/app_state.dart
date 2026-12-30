import 'dart:math';

import 'package:flutter/widgets.dart';

import 'models.dart';
import 'sample_data.dart';

typedef PuzzleResult = ({int points, bool earnedGift});
typedef PendingClaim = ({Store store, Reward reward});

class AppState extends ChangeNotifier {
  AppState({
    DateTime Function()? clock,
    this.countsEveryLevelAsOneDay = SampleData.countsEveryLevelAsOneDay,
  }) : _clock = clock ?? DateTime.now {
    _today = _philippineDate;
  }

  final DateTime Function() _clock;
  final bool countsEveryLevelAsOneDay;
  late DateTime _today;
  AppTab _tab = AppTab.play;
  bool _isLoggedIn = false;
  bool _isNumberVerified = false;
  String _name = '';
  String _email = '';
  String _mobile = '';
  String? _avatar;
  int _points = 0;
  int _level = 1;
  int _streakDays = 0;
  int _freeHints = 1;
  int _giftHints = 0;
  int _paidLevelsToday = 0;
  bool _hasFinishedLevelToday = false;
  bool _hasStreakToday = false;
  int _bonusWords = 0;
  bool _isDailyPuzzleDone = false;
  Map<String, DateTime> _lastClaims = const {};
  int _claimCount = 0;
  PendingClaim? _pendingClaim;
  List<ClaimedReward> _claimedRewards = const [];
  List<PointsEntry> _pointsHistory = const [];
  List<AppNotification> _notifications = const [];
  List<bool> _notificationSettings = const [true, true, true, false];

  AppTab get tab => _tab;
  bool get isLoggedIn => _isLoggedIn;
  bool get isNumberVerified => _isNumberVerified;
  String get name => _name;
  String get email => _email;
  String get mobile => _mobile;
  String? get avatar => _avatar;
  int get points => _points;
  int get level => _level;
  int get streakDays => _streakDays;
  int get hints => _freeHints + _giftHints;
  int get bonusWords => _bonusWords;
  bool get isDailyPuzzleDone => _isDailyPuzzleDone;
  bool get hasFinishedLevelToday => _hasFinishedLevelToday;

  int get levelsLeftWithPoints => max(0, SampleData.levelsWithPoints - _paidLevelsToday);

  int get pointsForNextLevel =>
      _isLoggedIn && levelsLeftWithPoints > 0 ? SampleData.pointsPerLevel : 0;

  int get pointsForDailyPuzzle =>
      _isLoggedIn && !_isDailyPuzzleDone ? SampleData.dailyPuzzlePoints : 0;

  bool get hasTooManyUnusedRewards => readyRewardCount >= SampleData.maxUnusedRewards;

  PendingClaim? get pendingClaim => _pendingClaim;
  List<ClaimedReward> get claimedRewards => _claimedRewards;
  List<PointsEntry> get pointsHistory => _pointsHistory;
  List<AppNotification> get notifications => _notifications;
  List<bool> get notificationSettings => _notificationSettings;
  Puzzle get puzzle => SampleData.puzzleForLevel(_level);

  int get newNotificationCount => _notifications.where((n) => n.isNew).length;

  int get readyRewardCount => rewardsWith(RewardStatus.ready).length;

  int get streakTilesDone {
    if (_streakDays == 0) return 0;
    final remainder = _streakDays % SampleData.streakLength;
    return remainder == 0 ? SampleData.streakLength : remainder;
  }

  int get pointsToFirstReward {
    final cheapest = SampleData.stores
        .expand((store) => store.rewards)
        .map((reward) => reward.points)
        .reduce((a, b) => a < b ? a : b);
    return cheapest > _points ? cheapest - _points : 0;
  }

  List<Store> get storesReadyToRedeem {
    return SampleData.stores
        .where((store) => availabilityOf(store, store.mainReward) == RewardAvailability.ready)
        .toList();
  }

  List<ClaimedReward> rewardsWith(RewardStatus status) {
    return _claimedRewards.where((r) => r.status == status).toList();
  }

  bool canAfford(Reward reward) => _points >= reward.points;

  void selectTab(AppTab tab) {
    _tab = tab;
    notifyListeners();
  }

  int stockLeft(Store store, Reward reward) {
    final isTaken = _lastClaims.containsKey(_claimKey(store, reward));
    return max(0, reward.monthlyStock - (isTaken ? 1 : 0));
  }

  DateTime? nextClaimDate(Store store, Reward reward) {
    final lastClaim = _lastClaims[_claimKey(store, reward)];
    if (lastClaim == null) return null;
    final next = _addDays(lastClaim, reward.daysBetweenClaims);
    return next.isAfter(_today) ? next : null;
  }

  RewardAvailability availabilityOf(Store store, Reward reward) {
    if (nextClaimDate(store, reward) != null) {
      return RewardAvailability.claimed;
    }
    if (stockLeft(store, reward) == 0) return RewardAvailability.noneLeft;
    return canAfford(reward) ? RewardAvailability.ready : RewardAvailability.notEnoughPoints;
  }

  ClaimedReward? claimedPromo(Store store, Promo promo) {
    return _claimedRewards.where((c) => c.storeName == store.name && c.reward == promo).firstOrNull;
  }

  PromoStatus promoStatusOf(Store store, Promo promo) {
    final claimed = claimedPromo(store, promo);
    if (claimed != null) {
      return claimed.status == RewardStatus.ready ? PromoStatus.claimed : PromoStatus.used;
    }
    if (promo.monthlyStock == 0) return PromoStatus.noneLeft;
    return hasFinishedLevelToday ? PromoStatus.ready : PromoStatus.locked;
  }

  String expiryOf(Reward reward) {
    return reward is Promo
        ? reward.endDate
        : monthAndDay(_addDays(_today, SampleData.daysToUseReward));
  }

  void refreshDay() {
    if (_startNewDay()) notifyListeners();
  }

  PuzzleResult completeLevel() {
    _startNewDay();
    final points = pointsForNextLevel;
    if (points > 0) _addPoints('Level $_level', 'Today', points);

    _level++;
    _hasFinishedLevelToday = true;
    if (points > 0) _paidLevelsToday++;
    final earnedGift = _addStreakDay();
    notifyListeners();
    return (points: points, earnedGift: earnedGift);
  }

  PuzzleResult completeDailyPuzzle() {
    _startNewDay();
    if (!_isLoggedIn || _isDailyPuzzleDone) {
      return (points: 0, earnedGift: false);
    }
    final points = pointsForDailyPuzzle;
    _addPoints('Daily puzzle', 'Today', points);
    _isDailyPuzzleDone = true;
    final earnedGift = _addStreakDay();
    notifyListeners();
    return (points: points, earnedGift: earnedGift);
  }

  bool _addStreakDay() {
    if (_hasStreakToday && !countsEveryLevelAsOneDay) return false;
    _hasStreakToday = true;
    _streakDays++;
    final earnedGift = _streakDays % SampleData.streakLength == 0;
    if (earnedGift) _giftHints += SampleData.streakGiftHints;
    return earnedGift;
  }

  bool addBonusWord() {
    _bonusWords++;
    final isFull = _bonusWords == SampleData.bonusWordsPerHint;
    if (isFull) {
      _bonusWords = 0;
      _giftHints++;
    }
    notifyListeners();
    return isFull;
  }

  void useHint() {
    if (hints == 0) return;
    if (_freeHints > 0) {
      _freeHints--;
    } else {
      _giftHints--;
    }
    notifyListeners();
  }

  void buyHint() {
    if (_points < SampleData.hintCost) return;
    _addPoints('Hint', 'Today', -SampleData.hintCost);
    notifyListeners();
  }

  void holdClaim(Store store, Reward reward) {
    _pendingClaim = (store: store, reward: reward);
  }

  PendingClaim? takePendingClaim() {
    final claim = _pendingClaim;
    _pendingClaim = null;
    return claim;
  }

  void signUp({required String name, required String email}) {
    _isLoggedIn = true;
    _name = name;
    _email = email;
    _notifications = SampleData.welcomeNotifications;
    _streakDays = min(_streakDays, SampleData.streakLength - 1);
    _addPoints('Welcome gift', 'Today', SampleData.welcomePoints);
    notifyListeners();
  }

  void logIn(String email) {
    _isLoggedIn = true;
    _isNumberVerified = true;
    _name = SampleData.memberName;
    _email = email;
    _mobile = SampleData.memberMobile;
    _avatar = SampleData.memberAvatar;
    _points = SampleData.memberPoints;
    _level = SampleData.memberLevel;
    _streakDays = SampleData.memberStreak;
    _freeHints = 1;
    _giftHints = 0;
    _paidLevelsToday = SampleData.memberLevelsToday;
    _hasFinishedLevelToday = true;
    _hasStreakToday = true;
    _bonusWords = SampleData.memberBonusWords;
    _isDailyPuzzleDone = false;
    _lastClaims = {
      for (final claimed in SampleData.claimedRewards)
        if (claimed.status == RewardStatus.ready)
          '${claimed.storeName}/${claimed.reward.name}': _addDays(_today, -1),
    };
    _claimedRewards = SampleData.claimedRewards;
    _pointsHistory = SampleData.pointsHistory;
    _notifications = SampleData.memberNotifications;
    notifyListeners();
  }

  void logOut() {
    _isLoggedIn = false;
    _isNumberVerified = false;
    _name = '';
    _email = '';
    _mobile = '';
    _avatar = null;
    _points = 0;
    _level = 1;
    _streakDays = 0;
    _freeHints = 1;
    _giftHints = 0;
    _paidLevelsToday = 0;
    _hasFinishedLevelToday = false;
    _hasStreakToday = false;
    _bonusWords = 0;
    _isDailyPuzzleDone = false;
    _lastClaims = const {};
    _pendingClaim = null;
    _claimedRewards = const [];
    _pointsHistory = const [];
    _notifications = const [];
    notifyListeners();
  }

  void updateName(String name) {
    _name = name;
    notifyListeners();
  }

  void updateEmail(String email) {
    _email = email;
    notifyListeners();
  }

  void verifyMobile(String mobile) {
    _mobile = mobile;
    _isNumberVerified = true;
    notifyListeners();
  }

  void updateAvatar(String avatar) {
    _avatar = avatar;
    notifyListeners();
  }

  void toggleNotificationSetting(int index) {
    _notificationSettings = [
      for (final (i, isOn) in _notificationSettings.indexed) i == index ? !isOn : isOn,
    ];
    notifyListeners();
  }

  void readNotification(AppNotification notification) {
    _notifications = [
      for (final item in _notifications) item == notification ? item.asRead() : item,
    ];
    notifyListeners();
  }

  ClaimedReward claim(Store store, Reward reward) {
    _claimCount++;
    final claimed = ClaimedReward(
      reward: reward,
      storeName: store.name,
      code: 'S${_claimCount.toString().padLeft(2, '0')}K${reward.points}',
      status: RewardStatus.ready,
      date: expiryOf(reward),
    );
    _claimedRewards = [claimed, ..._claimedRewards];
    _lastClaims = {..._lastClaims, _claimKey(store, reward): _today};
    if (reward.points > 0) {
      _addPoints('Reserved: ${reward.name.toLowerCase()}', 'Today, ${store.name}', -reward.points);
    }
    notifyListeners();
    return claimed;
  }

  void markUsed(ClaimedReward claimed) {
    _claimedRewards = [
      for (final item in _claimedRewards)
        item.code == claimed.code
            ? item.copyWith(status: RewardStatus.used, date: monthAndDay(_today))
            : item,
    ];
    notifyListeners();
  }

  DateTime get _philippineDate {
    final now = _clock().toUtc().add(const Duration(hours: 8));
    return DateTime.utc(now.year, now.month, now.day);
  }

  bool _startNewDay() {
    final date = _philippineDate;
    if (!date.isAfter(_today)) return false;

    final missedDay = date.difference(_today).inDays > 1;
    if (!countsEveryLevelAsOneDay && (missedDay || !_hasStreakToday)) {
      _streakDays = 0;
    }
    _today = date;
    _freeHints = 1;
    _paidLevelsToday = 0;
    _hasFinishedLevelToday = false;
    _hasStreakToday = false;
    _isDailyPuzzleDone = false;
    return true;
  }

  static DateTime _addDays(DateTime date, int days) => date.add(Duration(days: days));

  static String _claimKey(Store store, Reward reward) => '${store.name}/${reward.name}';

  void _addPoints(String title, String detail, int points) {
    _points += points;
    _pointsHistory = [PointsEntry(title: title, detail: detail, points: points), ..._pointsHistory];
  }
}

String monthAndDay(DateTime date) {
  const months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  return '${months[date.month - 1]} ${date.day}';
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({super.key, required AppState state, required super.child})
    : super(notifier: state);

  static AppState of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<AppStateScope>()!.notifier!;
  }

  static AppState read(BuildContext context) {
    return context.getInheritedWidgetOfExactType<AppStateScope>()!.notifier!;
  }
}

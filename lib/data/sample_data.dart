import 'models.dart';

abstract final class SampleData {
  static const showDemoNotes = true;
  static const demoCode = '123456';
  static const appVersion = '1.0.0';

  static const termsUrl = 'https://sulitra.example/terms';
  static const privacyUrl = 'https://sulitra.example/privacy';
  static const supportEmail = 'help@sulitra.example';

  static const memberName = 'Maria Santos';
  static const memberEmail = 'maria@email.example';
  static const memberMobile = '09000000000';
  static const memberPoints = 640;
  static const memberLevel = 12;
  static const memberStreak = 5;
  static const memberAvatar = 'assets/avatars/pandesal.svg';

  static const memberLevelsToday = 2;
  static const memberBonusWords = 4;

  static const pointsPerLevel = 10;
  static const levelsWithPoints = 5;
  static const dailyPuzzlePoints = 20;
  static const welcomePoints = 50;
  static const hintCost = 5;
  static const bonusWordsPerHint = 10;
  static const maxUnusedRewards = 3;
  static const daysToUseReward = 7;
  static const countsEveryLevelAsOneDay = true;
  static const streakGiftHints = 2;
  static const streakLength = 7;
  static const rewardExpiry = 'January 5';

  static const _storefront = StorePhoto(
    name: 'Storefront',
    asset: 'assets/sample_stores/storefront.svg',
  );

  static const _weekdays = DayHours(9, 20);

  static const _standardHours = [
    _weekdays,
    _weekdays,
    _weekdays,
    _weekdays,
    _weekdays,
    DayHours(9, 21),
    DayHours(10, 18),
  ];

  static const _standardAmenities = [
    Amenity(icon: 'parking', label: 'Street parking'),
    Amenity(icon: 'wheelchair', label: 'Wheelchair ramp'),
    Amenity(icon: 'payment', label: 'Cash and e-wallet'),
    Amenity(icon: 'wifi', label: 'Free Wi-Fi'),
  ];

  static const stores = [
    Store(
      name: 'Kanto Bakery',
      category: StoreCategory.food,
      about: 'Neighborhood bakery with fresh pandesal every morning.',
      distance: '350 m',
      rewards: [
        Reward(name: 'Three free pandesal', points: 200, monthlyStock: 12),
        Reward(name: 'Free ensaymada', points: 350, monthlyStock: 18),
        Reward(name: 'Free coffee with bread', points: 500, monthlyStock: 9),
        Reward(
          name: '20% off any cake',
          points: 900,
          monthlyStock: 10,
          minSpend: 450,
          maxDiscount: 90,
        ),
        Reward(name: 'Free slice of cake', points: 1200, monthlyStock: 5),
      ],
      photos: [
        _storefront,
        StorePhoto(name: 'Fresh pandesal', asset: 'assets/sample_stores/fresh_pandesal.svg'),
        StorePhoto(name: 'Counter', asset: 'assets/sample_stores/counter.svg'),
        StorePhoto(
          name: 'Ensaymada and coffee',
          asset: 'assets/sample_stores/ensaymada_coffee.svg',
        ),
      ],
      amenities: [
        Amenity(icon: 'parking', label: 'Parking, 6 slots'),
        Amenity(icon: 'dine_in', label: 'Dine-in, 12 seats'),
        Amenity(icon: 'wheelchair', label: 'Wheelchair ramp'),
        Amenity(icon: 'wifi', label: 'Free Wi-Fi'),
        Amenity(icon: 'payment', label: 'Cash and e-wallet'),
        Amenity(icon: 'restroom', label: 'Restroom'),
      ],
      hours: [
        DayHours(6, 19),
        DayHours(6, 19),
        DayHours(6, 19),
        DayHours(6, 19),
        DayHours(6, 19),
        DayHours(6, 20),
        DayHours(7, 12),
      ],
      mobile: '0900 000 0000',
      landline: '(02) 8000 0000',
      email: 'hello@kantobakery.example',
      address: '12 Mabini St, near Plaza Park',
      mapPoint: MapPoint(196, 276),
      closedNote: 'Closed on January 1',
      promo: Promo(
        name: 'Free brewed coffee',
        reason: 'Anniversary treat',
        endDate: 'January 16',
        total: 100,
        left: 42,
      ),
    ),
    Store(
      name: 'Milky Tea House',
      category: StoreCategory.drinks,
      about: 'Milk tea and fruit tea, brewed fresh through the day.',
      distance: '400 m',
      rewards: [
        Reward(name: 'Free pearl add-on', points: 150, monthlyStock: 30),
        Reward(name: 'Free regular milk tea', points: 600, monthlyStock: 10),
      ],
      photos: [_storefront],
      amenities: _standardAmenities,
      hours: _standardHours,
      mobile: '0900 000 0001',
      landline: '(02) 8000 0001',
      email: 'hello@milkytea.example',
      address: '8 Rizal Ave',
      mapPoint: MapPoint(134, 128),
    ),
    Store(
      name: 'Tambay Coffee',
      category: StoreCategory.drinks,
      about: 'Relaxed coffee shop with local beans and board games.',
      distance: '550 m',
      rewards: [
        Reward(name: 'Free size upgrade', points: 300, monthlyStock: 25),
        Reward(name: 'Free iced coffee', points: 700, monthlyStock: 0),
      ],
      photos: [_storefront],
      amenities: _standardAmenities,
      hours: _standardHours,
      mobile: '0900 000 0002',
      landline: '(02) 8000 0002',
      email: 'hello@tambay.example',
      address: '21 Luna St',
      mapPoint: MapPoint(292, 158),
    ),
    Store(
      name: 'Luntian Plants',
      category: StoreCategory.shops,
      about: 'Indoor plants, pots and soil for small homes.',
      distance: '700 m',
      rewards: [
        Reward(
          name: '10% off any pot',
          points: 400,
          monthlyStock: 20,
          minSpend: 200,
          maxDiscount: 40,
        ),
        Reward(name: 'Free starter plant', points: 950, monthlyStock: 8),
      ],
      photos: [_storefront],
      amenities: _standardAmenities,
      hours: _standardHours,
      mobile: '0900 000 0003',
      landline: '(02) 8000 0003',
      email: 'hello@luntian.example',
      address: '5 Bonifacio St',
      mapPoint: MapPoint(82, 344),
      promo: Promo(
        name: 'Free mini succulent',
        reason: 'Opening week',
        endDate: 'February 3',
        total: 60,
        left: 60,
      ),
    ),
    Store(
      name: 'Gupit Salon',
      category: StoreCategory.beauty,
      about: 'Haircuts, color and care for the whole family.',
      distance: '850 m',
      rewards: [
        Reward(name: 'Free hair wash', points: 800, monthlyStock: 15),
        Reward(
          name: '15% off a haircut',
          points: 1000,
          monthlyStock: 10,
          minSpend: 500,
          maxDiscount: 100,
        ),
      ],
      photos: [],
      amenities: _standardAmenities,
      hours: _standardHours,
      mobile: '0900 000 0004',
      landline: '(02) 8000 0004',
      email: 'hello@gupit.example',
      address: '30 Luna St',
      mapPoint: MapPoint(62, 88),
    ),
    Store(
      name: 'Sari Books',
      category: StoreCategory.shops,
      about: 'New and pre-loved books by local and foreign authors.',
      distance: '900 m',
      rewards: [
        Reward(
          name: '15% off one book',
          points: 500,
          monthlyStock: 20,
          minSpend: 250,
          maxDiscount: 50,
        ),
        Reward(name: 'Free tote bag', points: 1100, monthlyStock: 6),
      ],
      photos: [_storefront],
      amenities: _standardAmenities,
      hours: _standardHours,
      mobile: '0900 000 0005',
      landline: '(02) 8000 0005',
      email: 'hello@saribooks.example',
      address: '44 Bonifacio St',
      mapPoint: MapPoint(280, 380),
    ),
    Store(
      name: 'Pancit Corner',
      category: StoreCategory.food,
      about: 'Pancit and merienda favorites, cooked to order.',
      distance: '1.1 km',
      rewards: [
        Reward(name: 'Free iced tea', points: 250, monthlyStock: 20),
        Reward(name: 'Free lumpia', points: 450, monthlyStock: 14),
      ],
      photos: [_storefront],
      amenities: _standardAmenities,
      hours: _standardHours,
      mobile: '0900 000 0006',
      landline: '(02) 8000 0006',
      email: 'hello@pancitcorner.example',
      address: '17 Luna St',
      mapPoint: MapPoint(236, 84),
      promo: Promo(
        name: 'Free iced tea',
        reason: 'Summer treat',
        endDate: 'January 10',
        total: 100,
        left: 0,
      ),
    ),
    Store(
      name: 'Bisikleta Shop',
      category: StoreCategory.services,
      about: 'Bike repairs, parts and safety checks.',
      distance: '1.2 km',
      rewards: [
        Reward(name: 'Free tire check', points: 350, monthlyStock: 12),
        Reward(
          name: '10% off a tune-up',
          points: 850,
          monthlyStock: 10,
          minSpend: 425,
          maxDiscount: 85,
        ),
      ],
      photos: [_storefront],
      amenities: _standardAmenities,
      hours: _standardHours,
      mobile: '0900 000 0007',
      landline: '(02) 8000 0007',
      email: 'hello@bisikleta.example',
      address: '2 Mabini St',
      mapPoint: MapPoint(70, 226),
    ),
    Store(
      name: 'Ceramica Studio',
      category: StoreCategory.services,
      about: 'Beginner pottery classes in a bright studio.',
      distance: '1.4 km',
      rewards: [
        Reward(
          name: '10% off a class',
          points: 900,
          monthlyStock: 8,
          minSpend: 450,
          maxDiscount: 90,
        ),
      ],
      photos: [_storefront],
      amenities: _standardAmenities,
      hours: _standardHours,
      mobile: '0900 000 0008',
      landline: '(02) 8000 0008',
      email: 'hello@ceramica.example',
      address: '39 Mabini St',
      mapPoint: MapPoint(298, 262),
    ),
    Store(
      name: 'Nena Laundry',
      category: StoreCategory.services,
      about: 'Wash, dry and fold with same-day pickup.',
      distance: '1.6 km',
      rewards: [
        Reward(name: 'Free fabric softener', points: 200, monthlyStock: 20),
        Reward(
          name: '20% off one load',
          points: 650,
          monthlyStock: 12,
          minSpend: 325,
          maxDiscount: 65,
        ),
      ],
      photos: [_storefront],
      amenities: _standardAmenities,
      hours: _standardHours,
      mobile: '0900 000 0009',
      landline: '(02) 8000 0009',
      email: 'hello@nenalaundry.example',
      address: '61 Rizal Ave',
    ),
  ];

  static const claimedRewards = [
    ClaimedReward(
      reward: Reward(name: 'Free lumpia', points: 450),
      storeName: 'Pancit Corner',
      code: 'M7KQ4',
      status: RewardStatus.ready,
      date: rewardExpiry,
    ),
    ClaimedReward(
      reward: Reward(name: 'Free pearl add-on', points: 150),
      storeName: 'Milky Tea House',
      code: 'P3XW9',
      status: RewardStatus.used,
      date: 'December 20',
    ),
    ClaimedReward(
      reward: Reward(name: 'Free size upgrade', points: 300),
      storeName: 'Tambay Coffee',
      code: 'T8NB2',
      status: RewardStatus.used,
      date: 'December 12',
    ),
    ClaimedReward(
      reward: Reward(name: '10% off any pot', points: 400),
      storeName: 'Luntian Plants',
      code: 'L5RC6',
      status: RewardStatus.expired,
      date: 'December 1',
    ),
  ];

  static const pointsHistory = [
    PointsEntry(title: 'Level 11', detail: 'Today', points: 10),
    PointsEntry(title: 'Hint', detail: 'Today', points: -5),
    PointsEntry(title: 'Level 10', detail: 'Today', points: 10),
    PointsEntry(title: 'Reserved: free lumpia', detail: 'Yesterday, Pancit Corner', points: -450),
    PointsEntry(title: 'Daily puzzle', detail: 'Yesterday', points: 20),
    PointsEntry(
      title: 'Returned: 10% off any pot',
      detail: 'December 1, reward expired',
      points: 400,
    ),
    PointsEntry(title: 'Welcome gift', detail: 'November 20', points: 50),
  ];

  static const memberNotifications = [
    AppNotification(
      title: 'Your reward is waiting',
      message: 'Use your free lumpia by January 5.',
      time: 'Today, 9:00 AM',
      target: NotificationTarget.myRewards,
      isNew: true,
    ),
    AppNotification(
      title: 'Your free hint is ready',
      message: 'Keep your 5-day streak going.',
      time: 'Today, 8:00 AM',
      target: NotificationTarget.play,
      isNew: true,
    ),
    AppNotification(
      title: 'New store near you',
      message: 'Nena Laundry just joined, 1.6 km away.',
      time: 'December 27',
      target: NotificationTarget.stores,
    ),
  ];

  static const welcomeNotifications = [
    AppNotification(
      title: 'Welcome to Sulitra',
      message: 'We added 50 points to your account. Solve puzzles to earn more.',
      time: 'Just now',
      target: NotificationTarget.play,
      isNew: true,
    ),
  ];

  static const notificationOptions = [
    NotificationOption(name: 'Reward reminders', detail: 'Before a reward expires'),
    NotificationOption(name: 'Daily puzzle', detail: 'Free hint and streak'),
    NotificationOption(name: 'New stores', detail: 'When one joins nearby'),
    NotificationOption(name: 'Store promos', detail: 'Offers from partner stores'),
  ];

  static const helpTopics = [
    HelpTopic(
      question: "A store won't accept my reward",
      answer:
          'Show the short code under your QR. If it still doesn\'t work, '
          "email us and we'll return your points.",
    ),
    HelpTopic(
      question: 'My points are missing',
      answer:
          'Check Points first. Points for a reward are held until you use it '
          'or it expires.',
    ),
    HelpTopic(
      question: "I didn't get my code",
      answer:
          'Wait a minute, then tap Resend. Check that your number or email is '
          'right.',
    ),
    HelpTopic(
      question: 'How do I use a reward?',
      answer: 'Open Rewards, tap Show QR, and let the staff scan it.',
    ),
    HelpTopic(
      question: 'Why did I stop earning points?',
      answer:
          'Each day, $levelsWithPoints new levels and the daily puzzle give '
          'points. After that you can keep playing for fun. Points start '
          'again at midnight.',
    ),
  ];

  static const avatars = [
    Avatar(name: 'Pandesal', asset: 'assets/avatars/pandesal.svg'),
    Avatar(name: 'Kalamansi', asset: 'assets/avatars/kalamansi.svg'),
    Avatar(name: 'Mango', asset: 'assets/avatars/mango.svg'),
    Avatar(name: 'Milk tea', asset: 'assets/avatars/milk_tea.svg'),
    Avatar(name: 'Sorbetes', asset: 'assets/avatars/sorbetes.svg'),
    Avatar(name: 'Tarsier', asset: 'assets/avatars/tarsier.svg'),
    Avatar(name: 'Carabao', asset: 'assets/avatars/carabao.svg'),
    Avatar(name: 'Araw', asset: 'assets/avatars/araw.svg'),
    Avatar(name: 'Letter tile', asset: 'assets/avatars/letter_tile.svg'),
  ];

  static const puzzles = [
    Puzzle(
      letters: ['E', 'T', 'A'],
      bonusWords: {'ETA'},
      rows: 3,
      columns: 3,
      words: [
        WordPlacement('EAT', row: 1, column: 0, isAcross: true),
        WordPlacement('TEA', row: 0, column: 0, isAcross: false),
        WordPlacement('ATE', row: 0, column: 2, isAcross: false),
      ],
    ),
    Puzzle(
      letters: ['R', 'S', 'A', 'T'],
      bonusWords: {'ART', 'ARTS', 'SAT', 'TSAR'},
      rows: 4,
      columns: 4,
      words: [
        WordPlacement('STAR', row: 0, column: 0, isAcross: true),
        WordPlacement('TAR', row: 0, column: 1, isAcross: false),
        WordPlacement('RATS', row: 0, column: 3, isAcross: false),
        WordPlacement('RAT', row: 2, column: 1, isAcross: true),
      ],
    ),
    Puzzle(
      letters: ['M', 'G', 'E', 'A'],
      bonusWords: {'MAGE'},
      rows: 4,
      columns: 5,
      words: [
        WordPlacement('GAME', row: 0, column: 0, isAcross: true),
        WordPlacement('GEM', row: 0, column: 0, isAcross: false),
        WordPlacement('MEGA', row: 0, column: 2, isAcross: false),
        WordPlacement('AGE', row: 3, column: 2, isAcross: true),
      ],
    ),
    Puzzle(
      letters: ['B', 'D', 'R', 'E', 'A'],
      bonusWords: {
        'BEAD',
        'READ',
        'BARE',
        'DARE',
        'BED',
        'BAD',
        'BAR',
        'EAR',
        'ARE',
        'BARD',
        'BEARD',
        'BRED',
      },
      rows: 5,
      columns: 5,
      words: [
        WordPlacement('BREAD', row: 1, column: 0, isAcross: true),
        WordPlacement('BEAR', row: 1, column: 0, isAcross: false),
        WordPlacement('DEAR', row: 1, column: 4, isAcross: false),
        WordPlacement('RED', row: 0, column: 2, isAcross: false),
      ],
      foundAtStart: {'BEAR', 'RED'},
    ),
    Puzzle(
      letters: ['L', 'N', 'T', 'P', 'A', 'E'],
      rows: 7,
      columns: 7,
      words: [
        WordPlacement('PLANET', row: 1, column: 1, isAcross: true),
        WordPlacement('PANEL', row: 0, column: 3, isAcross: false),
        WordPlacement('PLAN', row: 1, column: 1, isAcross: false),
        WordPlacement('PALE', row: 3, column: 0, isAcross: true),
        WordPlacement('TALE', row: 1, column: 6, isAcross: false),
        WordPlacement('LANE', row: 4, column: 3, isAcross: true),
        WordPlacement('ANT', row: 4, column: 4, isAcross: false),
        WordPlacement('NEAT', row: 6, column: 1, isAcross: true),
      ],
      bonusWords: {'PLATE', 'PLANT', 'PLANE', 'LATE', 'LEAP', 'NET', 'PEN', 'TEN', 'TAP', 'LAP'},
    ),
  ];

  static const dailyPuzzle = Puzzle(
    letters: ['O', 'L', 'P', 'R', 'A'],
    rows: 5,
    columns: 5,
    words: [
      WordPlacement('PAROL', row: 2, column: 0, isAcross: true),
      WordPlacement('OPAL', row: 0, column: 1, isAcross: true),
      WordPlacement('ORAL', row: 4, column: 0, isAcross: true),
      WordPlacement('PAR', row: 0, column: 2, isAcross: false),
      WordPlacement('PRO', row: 2, column: 0, isAcross: false),
    ],
    bonusWords: {'LAP', 'PAL', 'ALP', 'POLAR', 'OAR', 'RAP'},
  );

  static Puzzle puzzleForLevel(int level) {
    return puzzles[(level - 1) % puzzles.length];
  }
}

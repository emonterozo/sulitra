import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_link.dart';
import '../../widgets/curved_tab_bar.dart';
import '../../widgets/points_pill.dart';
import '../../widgets/sign_up_button.dart';
import '../../widgets/store_tile.dart';
import '../../widgets/streak_tracker.dart';
import 'daily_puzzle_card.dart';
import 'level_card.dart';

class PlayScreen extends StatelessWidget {
  const PlayScreen({super.key});

  static const bool _isGuest = true;
  static const int _level = 1;
  static const int _wordCount = 3;
  static const int _streakDays = 0;
  static const int _streakTilesDone = 0;
  static const int _points = 50;
  static const int _levelPoints = 10;
  static const int _levelsWithPointsLeft = 5;
  static const bool _isDailyPuzzleDone = false;

  static const _levelsWithPoints = 5;

  String get _pointsMessage {
    return _levelsWithPointsLeft == 0
        ? 'All points earned! Keep playing for fun.'
        : '$_levelsWithPointsLeft of $_levelsWithPoints levels '
              'with points left today';
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.warmCream,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 8, 20, CurvedTabBar.heightOf(context) + 48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _PlayHeader(isGuest: _isGuest, points: _points, onSignUp: () {}),
              const SizedBox(height: 16),
              LevelCard(
                level: _level,
                wordCount: _wordCount,
                points: _isGuest ? 0 : _levelPoints,
                message: _isGuest ? null : _pointsMessage,
                onPlay: () {},
                onSignUp: () {},
              ),
              const SizedBox(height: 12),
              DailyPuzzleCard(isDone: _isDailyPuzzleDone, isGuest: _isGuest, onTap: () {}),
              const SizedBox(height: 16),
              StreakTracker(streakDays: _streakDays, tilesDone: _streakTilesDone),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _isGuest ? 'Rewards you can get' : 'Ready to redeem',
                      style: AppText.section,
                    ),
                  ),
                  AppLink(
                    label: 'All stores',
                    fontSize: 16,
                    height: 32,
                    isUnderlined: false,
                    onTap: () {},
                  ),
                ],
              ),
              StoreTile(
                name: 'Kanto Bakery',
                reward: 'Three free pandesal',
                points: 200,
                category: 'Food',
                distance: '350 m',
                canAfford: !_isGuest,
                isCompact: true,
                onTap: () {},
              ),
              StoreTile(
                name: 'Milky Tea House',
                reward: 'Free pearl add-on',
                points: 150,
                category: 'Drinks',
                distance: '400 m',
                canAfford: !_isGuest,
                isCompact: true,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlayHeader extends StatelessWidget {
  const _PlayHeader({required this.isGuest, required this.points, required this.onSignUp});

  final bool isGuest;
  final int points;
  final VoidCallback onSignUp;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AppArt('logo/logo_on_cream', width: 51, height: 44),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            'Sulitra',
            style: AppText.section.copyWith(fontSize: 25, height: 1, letterSpacing: -1),
          ),
        ),
        if (isGuest) SignUpButton(onPressed: onSignUp) else PointsPill(points: points),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../data/sample_data.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_link.dart';
import '../../widgets/curved_tab_bar.dart';
import '../../widgets/empty_rewards_card.dart';
import '../../widgets/points_header.dart';
import '../../widgets/store_tile.dart';
import '../../widgets/streak_tracker.dart';
import '../account/sign_up_screen.dart';
import '../stores/store_details_screen.dart';
import 'daily_puzzle_card.dart';
import 'level_card.dart';
import 'puzzle_screen.dart';

class PlayScreen extends StatelessWidget {
  const PlayScreen({super.key});

  static String _pointsMessage(int levelsLeft) {
    return levelsLeft == 0
        ? 'All points earned! Keep playing for fun.'
        : '$levelsLeft of ${SampleData.levelsWithPoints} levels '
              'with points left today';
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return ColoredBox(
      color: AppColors.warmCream,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 8, 20, CurvedTabBar.heightOf(context) + 48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _PlayHeader(),
              const SizedBox(height: 16),
              LevelCard(
                level: state.level,
                wordCount: state.puzzle.words.length,
                points: state.pointsForNextLevel,
                message: state.isLoggedIn ? _pointsMessage(state.levelsLeftWithPoints) : null,
                onPlay: () => openPage(context, const PuzzleScreen()),
              ),
              const SizedBox(height: 12),
              DailyPuzzleCard(
                isDone: state.isDailyPuzzleDone,
                isGuest: !state.isLoggedIn,
                onTap: () => openPage<void>(
                  context,
                  state.isLoggedIn ? const PuzzleScreen(isDaily: true) : const SignUpScreen(),
                ),
              ),
              const SizedBox(height: 16),
              StreakTracker(streakDays: state.streakDays, tilesDone: state.streakTilesDone),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      state.isLoggedIn ? 'Ready to redeem' : 'Rewards you can get',
                      style: AppText.section,
                    ),
                  ),
                  AppLink(
                    label: 'All stores',
                    fontSize: 16,
                    height: 32,
                    isUnderlined: false,
                    onTap: () => state.selectTab(AppTab.stores),
                  ),
                ],
              ),
              _ReadyToRedeem(state: state),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlayHeader extends StatelessWidget {
  const _PlayHeader();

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
        const PointsHeader(),
      ],
    );
  }
}

class _ReadyToRedeem extends StatelessWidget {
  const _ReadyToRedeem({required this.state});

  static const _maxStores = 2;

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final stores = state.isLoggedIn ? state.storesReadyToRedeem : SampleData.stores;

    if (stores.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: 8),
        child: EmptyRewardsCard.notEnoughPoints(state.pointsToFirstReward),
      );
    }

    return Column(
      children: [
        for (final store in stores.take(_maxStores))
          StoreTile(
            store: store,
            isCompact: true,
            onTap: () => openPage(context, StoreDetailsScreen(store: store)),
          ),
      ],
    );
  }
}

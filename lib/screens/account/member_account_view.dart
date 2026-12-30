import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_link.dart';
import '../../widgets/menu_card.dart';
import '../../widgets/user_avatar.dart';
import '../rewards/my_rewards_screen.dart';
import 'account_screen.dart';
import 'help_screen.dart';
import 'notifications_screen.dart';
import 'points_screen.dart';
import 'profile_screen.dart';

class MemberAccountView extends StatelessWidget {
  const MemberAccountView({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final showsProgress = state.claimedRewards.isEmpty && state.pointsToFirstReward > 0;
    final tileHeight = showsProgress ? 50.0 : 57.0;
    final newCount = state.newNotificationCount;
    final readyCount = state.readyRewardCount;

    return Column(
      children: [
        _MemberCard(state: state),
        if (showsProgress) ...[
          const SizedBox(height: 12),
          _FirstRewardBanner(pointsNeeded: state.pointsToFirstReward),
        ],
        SizedBox(height: showsProgress ? 12 : 16),
        MenuCard(
          children: [
            MenuTile(
              icon: 'tab_account',
              label: 'Profile',
              height: tileHeight,
              onTap: () => openPage<void>(context, const ProfileScreen()),
            ),
            MenuTile(
              icon: 'notifications',
              label: 'Notifications',
              badge: newCount == 0 ? null : '$newCount new',
              height: tileHeight,
              onTap: () => openPage<void>(context, const NotificationsScreen()),
            ),
            MenuTile(
              icon: 'rewards',
              label: 'Rewards',
              badge: readyCount == 0 ? null : '$readyCount ready',
              height: tileHeight,
              onTap: () => openPage<void>(context, const MyRewardsScreen()),
            ),
            MenuTile(
              icon: 'help',
              label: 'Help',
              height: tileHeight,
              onTap: () => openPage<void>(context, const HelpScreen()),
            ),
            ...aboutAppTiles(context, height: tileHeight),
          ],
        ),
        const SizedBox(height: 10),
        AppLink(label: 'Log out', isUnderlined: false, onTap: state.logOut),
      ],
    );
  }
}

class _MemberCard extends StatelessWidget {
  const _MemberCard({required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: AppColors.deepTeal, borderRadius: BorderRadius.circular(24)),
      child: Row(
        children: [
          const UserAvatar(),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(state.name, style: AppText.section.copyWith(color: AppColors.white)),
                Text(
                  'Level ${state.level}',
                  style: AppText.small.copyWith(color: AppColors.softGreen),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Semantics(
            button: true,
            label: 'See points history',
            child: InkWell(
              onTap: () => openPage<void>(context, const PointsScreen()),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${state.points}',
                    style: AppText.sheetTitle.copyWith(fontSize: 24, color: AppColors.gold),
                  ),
                  Text(
                    'points',
                    style: AppText.small.copyWith(
                      color: AppColors.white,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FirstRewardBanner extends StatelessWidget {
  const _FirstRewardBanner({required this.pointsNeeded});

  final int pointsNeeded;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.gold,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: () => AppStateScope.read(context).selectTab(AppTab.play),
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 10, 14, 10),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '$pointsNeeded more points to your first reward',
                  style: AppText.bodyBold.copyWith(height: 1.35),
                ),
              ),
              const SizedBox(width: 12),
              const AppIcon('chevron_right', size: 22),
            ],
          ),
        ),
      ),
    );
  }
}

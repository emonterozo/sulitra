import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_link.dart';
import '../../widgets/format_number.dart';
import '../../widgets/menu_card.dart';
import '../../widgets/user_avatar.dart';
import 'account_layout.dart';

class MemberAccountScreen extends StatelessWidget {
  const MemberAccountScreen({super.key});

  static const String _name = 'Maria Santos';
  static const int _level = 12;
  static const int _points = 640;
  static const String _appVersion = '1.0.0';
  static const String _avatar = 'assets/avatars/pandesal.svg';
  static const int _newNotifications = 2;
  static const int _readyRewards = 1;
  static const int _pointsToFirstReward = 0;

  @override
  Widget build(BuildContext context) {
    final showsProgress = _pointsToFirstReward > 0;
    final tileHeight = showsProgress ? 50.0 : 57.0;

    return AccountLayout(
      children: [
        _MemberCard(name: _name, avatar: _avatar, level: _level, points: _points, onPoints: () {}),
        if (showsProgress) ...[
          const SizedBox(height: 12),
          _FirstRewardBanner(pointsNeeded: _pointsToFirstReward, onTap: () {}),
        ],
        SizedBox(height: showsProgress ? 12 : 16),
        MenuCard(
          children: [
            MenuTile(icon: 'tab_account', label: 'Profile', height: tileHeight, onTap: () {}),
            MenuTile(
              icon: 'notifications',
              label: 'Notifications',
              badge: _newNotifications == 0 ? null : '$_newNotifications new',
              height: tileHeight,
              onTap: () {},
            ),
            MenuTile(
              icon: 'rewards',
              label: 'Rewards',
              badge: _readyRewards == 0 ? null : '$_readyRewards ready',
              height: tileHeight,
              onTap: () {},
            ),
            MenuTile(icon: 'help', label: 'Help', height: tileHeight, onTap: () {}),
            ...aboutAppTiles(
              appVersion: _appVersion,
              onTerms: () {},
              onPrivacy: () {},
              height: tileHeight,
            ),
          ],
        ),
        const SizedBox(height: 10),
        Center(
          child: AppLink(label: 'Log out', isUnderlined: false, onTap: () {}),
        ),
      ],
    );
  }
}

class _MemberCard extends StatelessWidget {
  const _MemberCard({
    required this.name,
    required this.avatar,
    required this.level,
    required this.points,
    required this.onPoints,
  });

  final String name;
  final String? avatar;
  final int level;
  final int points;
  final VoidCallback onPoints;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: AppColors.deepTeal, borderRadius: BorderRadius.circular(24)),
      child: Row(
        children: [
          UserAvatar(name: name, asset: avatar),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppText.section.copyWith(color: AppColors.white)),
                Text('Level $level', style: AppText.small.copyWith(color: AppColors.softGreen)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Semantics(
            button: true,
            label: 'See points history',
            child: InkWell(
              onTap: onPoints,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    formatNumber(points),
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
  const _FirstRewardBanner({required this.pointsNeeded, required this.onTap});

  final int pointsNeeded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.gold,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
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

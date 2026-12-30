import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../data/sample_data.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_page.dart';
import '../../widgets/segmented_tabs.dart';
import '../../widgets/tag.dart';
import '../rewards/my_rewards_screen.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int _tab = 0;

  void _open(AppNotification notification) {
    AppStateScope.read(context).readNotification(notification);
    switch (notification.target) {
      case NotificationTarget.play:
        goToTab(context, AppTab.play);
      case NotificationTarget.stores:
        goToTab(context, AppTab.stores);
      case NotificationTarget.myRewards:
        openPageFromHome(context, const MyRewardsScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return AppPage(
      title: 'Notifications',
      titleGap: 18,
      background: AppColors.warmCream,
      children: [
        const SizedBox(height: 16),
        SegmentedTabs(
          labels: const ['Inbox', 'Settings'],
          selected: _tab,
          onSelected: (index) => setState(() => _tab = index),
        ),
        const SizedBox(height: 16),
        if (_tab == 0)
          Column(
            spacing: 10,
            children: [
              for (final notification in state.notifications)
                _NotificationCard(notification: notification, onTap: () => _open(notification)),
            ],
          )
        else
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                for (final (index, option) in SampleData.notificationOptions.indexed)
                  _SettingRow(
                    option: option,
                    isOn: state.notificationSettings[index],
                    onChanged: () => state.toggleNotificationSetting(index),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({required this.notification, required this.onTap});

  final AppNotification notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(notification.title, style: AppText.cardTitle),
                    const SizedBox(height: 2),
                    Text(notification.message, style: AppText.detail),
                    const SizedBox(height: 4),
                    Text(
                      notification.time,
                      style: AppText.small.copyWith(color: AppColors.greyText),
                    ),
                  ],
                ),
              ),
              if (notification.isNew) ...[
                const SizedBox(width: 12),
                const Tag('New', fontSize: 14, radius: 8),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({required this.option, required this.isOn, required this.onChanged});

  final NotificationOption option;
  final bool isOn;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 76),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(option.name, style: AppText.bodyBold),
                  Text(option.detail, style: AppText.small.copyWith(color: AppColors.greyText)),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Switch(
              value: isOn,
              onChanged: (_) => onChanged(),
              activeTrackColor: AppColors.teal,
              inactiveTrackColor: AppColors.inactive,
              thumbColor: const WidgetStatePropertyAll(AppColors.white),
              thumbIcon: const WidgetStatePropertyAll(Icon(null)),
              trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
            ),
          ],
        ),
      ),
    );
  }
}

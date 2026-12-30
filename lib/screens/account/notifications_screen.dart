import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_page.dart';
import '../../widgets/segmented_tabs.dart';
import '../../widgets/tag.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const _settings = [
    ('Reward reminders', 'Before a reward expires'),
    ('Daily puzzle', 'Free hint and streak'),
    ('New stores', 'When one joins nearby'),
    ('Store promos', 'Offers from partner stores'),
  ];

  final _isOn = [true, true, true, false];
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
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
              NotificationCard(
                title: 'Your reward is waiting',
                message: 'Use your three free pandesal by January 5.',
                time: 'Today, 9:00 AM',
                isNew: true,
                onTap: () {},
              ),
              NotificationCard(
                title: 'Your free hint is ready',
                message: 'Keep your 5-day streak going.',
                time: 'Today, 8:00 AM',
                isNew: true,
                onTap: () {},
              ),
              NotificationCard(
                title: 'New store near you',
                message: 'Nena Laundry just joined, 1.6 km away.',
                time: 'December 27',
                onTap: () {},
              ),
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
                for (final (index, (name, detail)) in _settings.indexed)
                  NotificationSettingRow(
                    name: name,
                    detail: detail,
                    isOn: _isOn[index],
                    onChanged: (value) => setState(() => _isOn[index] = value),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.title,
    required this.message,
    required this.time,
    required this.onTap,
    this.isNew = false,
  });

  final String title;
  final String message;
  final String time;
  final VoidCallback onTap;
  final bool isNew;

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
                    Text(title, style: AppText.cardTitle),
                    const SizedBox(height: 2),
                    Text(message, style: AppText.detail),
                    const SizedBox(height: 4),
                    Text(time, style: AppText.small.copyWith(color: AppColors.greyText)),
                  ],
                ),
              ),
              if (isNew) ...[const SizedBox(width: 12), const Tag('New', fontSize: 14, radius: 8)],
            ],
          ),
        ),
      ),
    );
  }
}

class NotificationSettingRow extends StatelessWidget {
  const NotificationSettingRow({
    super.key,
    required this.name,
    required this.detail,
    required this.isOn,
    required this.onChanged,
  });

  final String name;
  final String detail;
  final bool isOn;
  final ValueChanged<bool> onChanged;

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
                  Text(name, style: AppText.bodyBold),
                  Text(detail, style: AppText.small.copyWith(color: AppColors.greyText)),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Switch(
              value: isOn,
              onChanged: onChanged,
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

import 'package:material_ui/material_ui.dart';

import '../../data/models.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';

class OpenStatus extends StatelessWidget {
  const OpenStatus({super.key, required this.hours});

  final List<DayHours> hours;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = hours[now.weekday - 1];
    final isOpen = today.isOpenAt(now);
    final label = isOpen
        ? 'Open now, closes at ${today.closingLabel}'
        : now.hour < today.opens
        ? 'Closed now, opens at ${today.openingLabel}'
        : 'Closed now, opens tomorrow at '
              '${hours[now.weekday % 7].openingLabel}';

    return Text(
      label,
      style: AppText.label.copyWith(
        height: 1.45,
        color: isOpen ? AppColors.teal : AppColors.danger,
      ),
    );
  }
}

class StoreHours extends StatelessWidget {
  const StoreHours({super.key, required this.hours, this.note});

  static const _dayNames = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  final List<DayHours> hours;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now().weekday - 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, day) in hours.indexed)
          _HoursRow(day: _dayNames[index], hours: day.label, isToday: index == today),
        if (note != null) ...[
          const SizedBox(height: 8),
          Text(note!, style: AppText.small.copyWith(color: AppColors.greyText)),
        ],
      ],
    );
  }
}

class _HoursRow extends StatelessWidget {
  const _HoursRow({required this.day, required this.hours, required this.isToday});

  final String day;
  final String hours;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final style = isToday ? AppText.detail.copyWith(fontWeight: FontWeight.w800) : AppText.detail;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: isToday ? 12 : 0, vertical: 6),
      decoration: BoxDecoration(
        color: isToday ? AppColors.warmCream : null,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Expanded(child: Text(isToday ? '$day, today' : day, style: style)),
          Text(hours, style: style),
        ],
      ),
    );
  }
}

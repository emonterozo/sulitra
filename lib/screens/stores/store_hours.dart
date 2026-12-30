import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';

class OpenStatus extends StatelessWidget {
  const OpenStatus({super.key, required this.label, required this.isOpen});

  final String label;
  final bool isOpen;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: AppText.label.copyWith(
        height: 1.45,
        color: isOpen ? AppColors.teal : AppColors.danger,
      ),
    );
  }
}

class HoursRow extends StatelessWidget {
  const HoursRow({super.key, required this.day, required this.hours, this.isToday = false});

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

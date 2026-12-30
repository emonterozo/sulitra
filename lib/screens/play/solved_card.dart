import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_button.dart';

class SolvedCard extends StatelessWidget {
  const SolvedCard({
    super.key,
    required this.message,
    required this.nextLabel,
    required this.onNext,
    required this.linkLabel,
    required this.onLinkTap,
  });

  final String message;
  final String nextLabel;
  final VoidCallback onNext;
  final String linkLabel;
  final VoidCallback onLinkTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 14),
      decoration: BoxDecoration(
        color: AppColors.warmCream,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const AppArt('art/ok_hand', width: 64, height: 64),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Sulit! Puzzle solved',
                  style: AppText.pageTitle.copyWith(height: 1.15, color: AppColors.deepTeal),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(message, style: AppText.body.copyWith(color: AppColors.deepTeal)),
          const SizedBox(height: 16),
          AppButton(
            label: nextLabel,
            style: AppButtonStyle.gold,
            height: 56,
            fontSize: 20,
            onPressed: onNext,
          ),
          AppButton(
            label: linkLabel,
            style: AppButtonStyle.text,
            height: 44,
            fontSize: 17,
            onPressed: onLinkTap,
          ),
        ],
      ),
    );
  }
}

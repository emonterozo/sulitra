import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_sheet.dart';
import '../../widgets/points_pill.dart';

class HintSheet extends StatelessWidget {
  const HintSheet({super.key});

  static const bool _isGuest = true;
  static const int _points = 640;
  static const int _price = 5;
  static const int _welcomePoints = 50;

  @override
  Widget build(BuildContext context) {
    final canPay = _points >= _price;

    return AppSheet(
      title: 'Get a hint',
      children: [
        const SizedBox(height: 4),
        const Text(
          'Reveals one letter. Your next free hint comes tomorrow.',
          style: AppText.detail,
        ),
        const SizedBox(height: 18),
        _HintOption(
          leading: const AppIcon('watch_ad', size: 26, color: AppColors.white),
          title: 'Watch a short ad',
          price: 'Free',
          background: AppColors.teal,
          foreground: AppColors.white,
          onTap: () {},
        ),
        const SizedBox(height: 12),
        if (_isGuest)
          _HintOption(
            leading: const PointsCoin(size: 26),
            title: 'Sign up to use points',
            detail: 'You get $_welcomePoints free points',
            background: AppColors.warmCream,
            foreground: AppColors.deepTeal,
            onTap: () {},
          )
        else
          _HintOption(
            leading: const PointsCoin(size: 26),
            title: 'Use points',
            detail: canPay ? 'You have $_points' : 'Not enough points yet',
            price: '$_price points',
            background: AppColors.warmCream,
            foreground: AppColors.deepTeal,
            onTap: canPay ? () {} : null,
          ),
        const SizedBox(height: 8),
        AppButton(
          label: 'Not now',
          style: AppButtonStyle.text,
          height: 48,
          fontSize: 17,
          onPressed: () => closeSheet(context),
        ),
      ],
    );
  }
}

class _HintOption extends StatelessWidget {
  const _HintOption({
    required this.leading,
    required this.title,
    required this.background,
    required this.foreground,
    required this.onTap,
    this.detail,
    this.price,
  });

  final Widget leading;
  final String title;
  final String? price;
  final Color background;
  final Color foreground;
  final VoidCallback? onTap;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 68),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                leading,
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppText.cardTitle.copyWith(
                          fontWeight: FontWeight.w700,
                          color: foreground,
                        ),
                      ),
                      if (detail != null)
                        Text(detail!, style: AppText.small.copyWith(color: foreground)),
                    ],
                  ),
                ),
                if (price != null) Text(price!, style: AppText.label.copyWith(color: foreground)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

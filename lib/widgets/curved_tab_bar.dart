import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_icon.dart';

enum AppTab { play, stores, account }

class CurvedTabBar extends StatelessWidget {
  const CurvedTabBar({super.key, required this.selected, required this.onSelected});

  static const itemsHeight = 72.0;
  static const _overhang = 31.0;

  final AppTab selected;
  final ValueChanged<AppTab> onSelected;

  static double heightOf(BuildContext context) {
    final inset = MediaQuery.viewPaddingOf(context).bottom;
    return itemsHeight + math.max(inset, 16);
  }

  @override
  Widget build(BuildContext context) {
    final barHeight = heightOf(context);

    return SizedBox(
      height: barHeight + _overhang,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: barHeight,
            child: const CustomPaint(painter: _TabBarPainter()),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: _overhang + 12,
            height: 60,
            child: Row(
              children: [
                Expanded(
                  child: _TabItem(
                    icon: 'tab_play',
                    label: 'Play',
                    isSelected: selected == AppTab.play,
                    onTap: () => onSelected(AppTab.play),
                  ),
                ),
                const SizedBox(width: 100),
                Expanded(
                  child: _TabItem(
                    icon: 'tab_account',
                    label: 'Account',
                    isSelected: selected == AppTab.account,
                    onTap: () => onSelected(AppTab.account),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: 103,
            child: Center(
              child: _StoresTab(
                isSelected: selected == AppTab.stores,
                onTap: () => onSelected(AppTab.stores),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.gold : AppColors.white;

    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppIcon(icon, size: 26, color: color),
            Text(
              label,
              textScaler: TextScaler.noScaling,
              style: AppText.smallBold.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoresTab extends StatelessWidget {
  const _StoresTab({required this.isSelected, required this.onTap});

  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: 80,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 64,
                height: 64,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.gold,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: Color(0x47101C33), offset: Offset(0, 4), blurRadius: 10),
                  ],
                ),
                child: const AppIcon('tab_stores', size: 32),
              ),
              Text(
                'Stores',
                textScaler: TextScaler.noScaling,
                style: AppText.smallBold.copyWith(
                  fontWeight: FontWeight.w800,
                  color: isSelected ? AppColors.gold : AppColors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabBarPainter extends CustomPainter {
  const _TabBarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.width / 2;
    final path = Path()
      ..moveTo(0, 26)
      ..quadraticBezierTo(0, 0, 26, 0)
      ..lineTo(center - 59, 0)
      ..cubicTo(center - 46, 0, center - 42, 6, center - 39, 14)
      ..arcToPoint(Offset(center + 39, 14), radius: const Radius.circular(41), clockwise: false)
      ..cubicTo(center + 42, 6, center + 46, 0, center + 59, 0)
      ..lineTo(size.width - 26, 0)
      ..quadraticBezierTo(size.width, 0, size.width, 26)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      path.shift(const Offset(0, -3)),
      Paint()
        ..color = const Color(0x29101C33)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    canvas.drawPath(path, Paint()..color = AppColors.deepTeal);
  }

  @override
  bool shouldRepaint(_TabBarPainter oldDelegate) => false;
}

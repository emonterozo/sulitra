import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';

class PuzzleAction extends StatelessWidget {
  const PuzzleAction({
    super.key,
    required this.label,
    required this.child,
    this.onTap,
    this.color = AppColors.teal,
    this.badge,
    this.semanticLabel,
  });

  final String label;
  final Widget child;
  final VoidCallback? onTap;
  final Color color;
  final int? badge;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: onTap != null,
      label: semanticLabel,
      excludeSemantics: semanticLabel != null,
      onTap: semanticLabel == null ? null : onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: 56,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: child,
                  ),
                  if (badge != null && badge! > 0)
                    Positioned(right: -8, top: -8, child: _ActionBadge(badge!)),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.visible,
                style: AppText.small.copyWith(fontSize: 14, height: 1.2, color: AppColors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionBadge extends StatelessWidget {
  const _ActionBadge(this.count);

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 24),
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(12)),
      child: Text(
        '$count',
        textScaler: TextScaler.noScaling,
        style: AppText.smallBold.copyWith(
          height: 1,
          fontWeight: FontWeight.w800,
          color: AppColors.deepTeal,
        ),
      ),
    );
  }
}

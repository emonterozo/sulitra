import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_button.dart';
import '../../widgets/tag.dart';
import '../rewards/claim_flow.dart';
import '../rewards/reward_qr_screen.dart';

class PromoCard extends StatelessWidget {
  const PromoCard({super.key, required this.store, required this.promo});

  final Store store;
  final Promo promo;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final status = state.promoStatusOf(store, promo);
    final claimed = state.claimedPromo(store, promo);
    final isOver = status == PromoStatus.noneLeft;
    final foreground = isOver ? AppColors.deepTeal : AppColors.white;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isOver ? AppColors.mutedTag : AppColors.deepTeal,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Tag(
                      'Promo',
                      color: isOver ? AppColors.white : AppColors.softGreen,
                      fontSize: 14,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      promo.name,
                      style: AppText.section.copyWith(fontSize: 22, height: 1.2, color: foreground),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      promo.reason,
                      style: AppText.detail.copyWith(
                        color: isOver ? AppColors.greyText : AppColors.softGreen,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(switch (status) {
                      PromoStatus.noneLeft => 'All ${promo.total} were claimed',
                      PromoStatus.claimed || PromoStatus.used => claimed!.dateLabel,
                      _ =>
                        'Ends ${promo.endDate}, '
                            '${promo.monthlyStock} left',
                    }, style: AppText.label.copyWith(color: foreground)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              AppArt(
                isOver ? 'art/empty_gift_sleeping' : 'art/gift_happy_small',
                width: 88,
                height: 108,
              ),
            ],
          ),
          if (status case PromoStatus.ready || PromoStatus.locked || PromoStatus.claimed) ...[
            const SizedBox(height: 16),
            _PromoButton(
              status: status,
              onPressed: () => switch (status) {
                PromoStatus.locked => goToTab(context, AppTab.play),
                PromoStatus.claimed => openPage<void>(context, RewardQrScreen(claimed: claimed!)),
                _ => ClaimFlow.start(context, store, promo),
              },
            ),
          ],
        ],
      ),
    );
  }
}

class _PromoButton extends StatelessWidget {
  const _PromoButton({required this.status, required this.onPressed});

  final PromoStatus status;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final (label, style) = switch (status) {
      PromoStatus.locked => ('Play 1 level to unlock', AppButtonStyle.lightOutline),
      PromoStatus.claimed => ('Show my QR code', AppButtonStyle.primary),
      _ => ('Get it free', AppButtonStyle.light),
    };

    return AppButton(
      label: label,
      style: style,
      height: 48,
      fontSize: 17,
      radius: 14,
      onPressed: onPressed,
    );
  }
}

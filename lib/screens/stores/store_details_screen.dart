import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../validators.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_link.dart';
import '../../widgets/menu_card.dart';
import '../account/sign_up_screen.dart';
import '../rewards/claim_flow.dart';
import 'photo_gallery.dart';
import 'promo_card.dart';
import 'reward_tile.dart';
import 'store_hours.dart';

class StoreDetailsScreen extends StatefulWidget {
  const StoreDetailsScreen({super.key, required this.store, this.claimOnOpen});

  final Store store;
  final Reward? claimOnOpen;

  @override
  State<StoreDetailsScreen> createState() => _StoreDetailsScreenState();
}

class _StoreDetailsScreenState extends State<StoreDetailsScreen> {
  Store get store => widget.store;

  @override
  void initState() {
    super.initState();
    final reward = widget.claimOnOpen;
    if (reward == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (mounted) await ClaimFlow.start(context, store, reward);
    });
  }

  Future<void> _call() async {
    await openLink(context, Uri(scheme: 'tel', path: digitsOnly(store.mobile)));
  }

  Future<void> _openDirections() async {
    await openLink(
      context,
      Uri.https('www.google.com', '/maps/search/', {
        'api': '1',
        'query': '${store.name}, ${store.address}',
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final rewardCount = store.rewards.length;
    final promo = store.promo;

    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.only(bottom: MediaQuery.viewPaddingOf(context).bottom + 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                PhotoGallery(store: store),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 18),
                      Text(
                        store.name,
                        style: AppText.pageTitle.copyWith(fontSize: 31, height: 1.15),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${store.about} ${store.distance} away.',
                        style: AppText.detail.copyWith(height: 1.45),
                      ),
                      const SizedBox(height: 4),
                      OpenStatus(hours: store.hours),
                      const SizedBox(height: 14),
                      Row(
                        spacing: 10,
                        children: [
                          Expanded(
                            child: _ContactButton(icon: 'phone', label: 'Call', onPressed: _call),
                          ),
                          Expanded(
                            child: _ContactButton(
                              icon: 'location_pin',
                              label: 'Directions',
                              onPressed: _openDirections,
                            ),
                          ),
                        ],
                      ),
                      if (promo != null) ...[
                        const SizedBox(height: 18),
                        PromoCard(store: store, promo: promo),
                      ],
                      _SectionTitle(
                        rewardCount == 1 ? '1 reward' : '$rewardCount rewards',
                        trailing: state.isLoggedIn
                            ? Text(
                                'You have ${formatNumber(state.points)} points',
                                style: AppText.detail,
                              )
                            : AppLink(
                                label: 'Sign up to earn points',
                                fontSize: 16,
                                height: 28,
                                onTap: () => openPage<void>(context, const SignUpScreen()),
                              ),
                      ),
                      const SizedBox(height: 10),
                      Column(
                        spacing: 8,
                        children: [
                          for (final reward in store.rewards)
                            RewardTile(
                              store: store,
                              reward: reward,
                              onRedeem: () => ClaimFlow.start(context, store, reward),
                            ),
                        ],
                      ),
                      const _SectionTitle('Good to know'),
                      const SizedBox(height: 12),
                      _AmenityGrid(amenities: store.amenities),
                      const _SectionTitle('Store hours'),
                      const SizedBox(height: 10),
                      StoreHours(hours: store.hours, note: store.closedNote),
                      const _SectionTitle('Contact'),
                      const SizedBox(height: 6),
                      DividedColumn(
                        children: [
                          _ContactRow('phone', 'Mobile', store.mobile),
                          _ContactRow('phone', 'Landline', store.landline),
                          _ContactRow('email', 'Email', store.email),
                          _ContactRow('location_pin', 'Address', store.address),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Positioned(
            left: 20,
            top: 0,
            child: SafeArea(
              child: Padding(padding: EdgeInsets.only(top: 8), child: AppBackButton()),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 28),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Expanded(child: Text(title, style: AppText.section.copyWith(fontSize: 21))),
          ?trailing,
        ],
      ),
    );
  }
}

class _ContactButton extends StatelessWidget {
  const _ContactButton({required this.icon, required this.label, required this.onPressed});

  final String icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return AppButton(
      label: label,
      style: AppButtonStyle.outline,
      height: 48,
      fontSize: 17,
      radius: 14,
      icon: AppIcon(icon, size: 20, color: AppColors.teal),
      onPressed: onPressed,
    );
  }
}

class _AmenityGrid extends StatelessWidget {
  const _AmenityGrid({required this.amenities});

  final List<Amenity> amenities;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Wrap(
          spacing: 10,
          runSpacing: 14,
          children: [
            for (final amenity in amenities)
              SizedBox(
                width: (constraints.maxWidth - 10) / 2,
                child: Row(
                  children: [
                    AppIcon(amenity.icon, size: 22, color: AppColors.teal),
                    const SizedBox(width: 8),
                    Expanded(child: Text(amenity.label, style: AppText.small)),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow(this.icon, this.label, this.value);

  final String icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 55),
      child: Row(
        children: [
          AppIcon(icon, size: 22, color: AppColors.teal),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppText.small.copyWith(fontSize: 14, color: AppColors.greyText)),
                Text(value, style: AppText.label.copyWith(height: 1.35)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

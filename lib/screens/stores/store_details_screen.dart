import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_link.dart';
import '../../widgets/format_number.dart';
import '../../widgets/menu_card.dart';
import 'photo_gallery.dart';
import 'promo_card.dart';
import 'reward_tile.dart';
import 'store_hours.dart';

class StoreDetailsScreen extends StatelessWidget {
  const StoreDetailsScreen({super.key});

  static final _photos = [
    for (final name in const ['storefront', 'fresh_pandesal', 'counter', 'ensaymada_coffee'])
      SvgPicture.asset('assets/sample_stores/$name.svg', fit: BoxFit.cover),
  ];
  static const bool _isGuest = false;
  static const String _name = 'Kanto Bakery';
  static const String _about = 'Neighborhood bakery with fresh pandesal every morning. 350 m away.';
  static const String _openLabel = 'Open now, closes at 7 PM';
  static const bool _isOpen = true;
  static const List<AmenityLabel> _amenities = [
    AmenityLabel(icon: 'parking', label: 'Parking, 6 slots'),
    AmenityLabel(icon: 'dine_in', label: 'Dine-in, 12 seats'),
    AmenityLabel(icon: 'wheelchair', label: 'Wheelchair ramp'),
    AmenityLabel(icon: 'wifi', label: 'Free Wi-Fi'),
    AmenityLabel(icon: 'payment', label: 'Cash and e-wallet'),
    AmenityLabel(icon: 'restroom', label: 'Restroom'),
  ];
  static const List<HoursRow> _hours = [
    HoursRow(day: 'Monday', hours: '6 AM to 7 PM'),
    HoursRow(day: 'Tuesday', hours: '6 AM to 7 PM'),
    HoursRow(day: 'Wednesday', hours: '6 AM to 7 PM'),
    HoursRow(day: 'Thursday', hours: '6 AM to 7 PM', isToday: true),
    HoursRow(day: 'Friday', hours: '6 AM to 7 PM'),
    HoursRow(day: 'Saturday', hours: '6 AM to 8 PM'),
    HoursRow(day: 'Sunday', hours: '7 AM to 12 PM'),
  ];
  static const List<ContactRow> _contacts = [
    ContactRow(icon: 'phone', label: 'Mobile', value: '0900 000 0000'),
    ContactRow(icon: 'phone', label: 'Landline', value: '(02) 8000 0000'),
    ContactRow(icon: 'email', label: 'Email', value: 'hello@kantobakery.example'),
    ContactRow(icon: 'location_pin', label: 'Address', value: '12 Mabini St, near Plaza Park'),
  ];
  static const int _points = 640;
  static const String _hoursNote = 'Closed on January 1';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.only(bottom: MediaQuery.viewPaddingOf(context).bottom + 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                PhotoGallery(storeName: _name, photos: _photos),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 18),
                      Text(_name, style: AppText.pageTitle.copyWith(fontSize: 31, height: 1.15)),
                      const SizedBox(height: 4),
                      Text(_about, style: AppText.detail.copyWith(height: 1.45)),
                      const SizedBox(height: 4),
                      OpenStatus(label: _openLabel, isOpen: _isOpen),
                      const SizedBox(height: 14),
                      Row(
                        spacing: 10,
                        children: [
                          Expanded(
                            child: _ContactButton(icon: 'phone', label: 'Call', onPressed: () {}),
                          ),
                          Expanded(
                            child: _ContactButton(
                              icon: 'location_pin',
                              label: 'Directions',
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      PromoCard(
                        status: PromoStatus.ready,
                        name: 'Free brewed coffee',
                        reason: 'Anniversary treat',
                        detail: 'Ends January 16, 42 left',
                        onPressed: () {},
                      ),
                      _SectionTitle(
                        '5 rewards',
                        trailing: !_isGuest
                            ? Text(
                                'You have ${formatNumber(_points)} points',
                                style: AppText.detail,
                              )
                            : AppLink(
                                label: 'Sign up to earn points',
                                fontSize: 16,
                                height: 28,
                                onTap: () {},
                              ),
                      ),
                      const SizedBox(height: 10),
                      Column(
                        spacing: 8,
                        children: [
                          RewardTile(
                            name: 'Three free pandesal',
                            points: 200,
                            stock: '12 left this month',
                            availability: _isGuest
                                ? RewardAvailability.guest
                                : RewardAvailability.ready,
                            onRedeem: () {},
                          ),
                          RewardTile(
                            name: 'Free ensaymada',
                            points: 350,
                            stock: 'Get it again on January 6',
                            availability: _isGuest
                                ? RewardAvailability.guest
                                : RewardAvailability.claimed,
                            onRedeem: () {},
                          ),
                          RewardTile(
                            name: 'Free coffee with bread',
                            points: 500,
                            stock: 'None left this month',
                            availability: _isGuest
                                ? RewardAvailability.guest
                                : RewardAvailability.noneLeft,
                            onRedeem: () {},
                          ),
                          RewardTile(
                            name: '20% off any cake',
                            points: 900,
                            stock: '10 left this month',
                            condition: 'Spend ₱450, save up to ₱90',
                            pointsToGo: 260,
                            availability: _isGuest
                                ? RewardAvailability.guest
                                : RewardAvailability.notEnoughPoints,
                            onRedeem: () {},
                          ),
                          RewardTile(
                            name: 'Free slice of cake',
                            points: 1200,
                            stock: '5 left this month',
                            pointsToGo: 560,
                            availability: _isGuest
                                ? RewardAvailability.guest
                                : RewardAvailability.notEnoughPoints,
                            onRedeem: () {},
                          ),
                        ],
                      ),
                      const _SectionTitle('Good to know'),
                      const SizedBox(height: 12),
                      _AmenityGrid(amenities: _amenities),
                      const _SectionTitle('Store hours'),
                      const SizedBox(height: 10),
                      ..._hours,
                      ...[
                        const SizedBox(height: 8),
                        Text(_hoursNote, style: AppText.small.copyWith(color: AppColors.greyText)),
                      ],
                      const _SectionTitle('Contact'),
                      const SizedBox(height: 6),
                      DividedColumn(children: _contacts),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 20,
            top: 0,
            child: SafeArea(
              child: Padding(padding: const EdgeInsets.only(top: 8), child: AppBackButton()),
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

  final List<AmenityLabel> amenities;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Wrap(
          spacing: 10,
          runSpacing: 14,
          children: [
            for (final amenity in amenities)
              SizedBox(width: (constraints.maxWidth - 10) / 2, child: amenity),
          ],
        );
      },
    );
  }
}

class ContactRow extends StatelessWidget {
  const ContactRow({super.key, required this.icon, required this.label, required this.value});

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

class AmenityLabel extends StatelessWidget {
  const AmenityLabel({super.key, required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppIcon(icon, size: 22, color: AppColors.teal),
        const SizedBox(width: 8),
        Expanded(child: Text(label, style: AppText.small)),
      ],
    );
  }
}

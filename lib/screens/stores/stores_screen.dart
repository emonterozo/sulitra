import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/curved_tab_bar.dart';
import '../../widgets/points_pill.dart';
import '../../widgets/sign_up_button.dart';
import '../../widgets/store_tile.dart';
import 'category_filter.dart';
import 'store_map.dart';
import 'store_pin.dart';
import 'store_search_field.dart';
import 'view_switch_button.dart';

class StoresScreen extends StatefulWidget {
  const StoresScreen({super.key});

  @override
  State<StoresScreen> createState() => _StoresScreenState();
}

class _StoresScreenState extends State<StoresScreen> {
  static const bool _isGuest = true;
  static const List<String> _categories = ['All', 'Food', 'Drinks', 'Beauty', 'Shops', 'Services'];
  static const int _points = 640;
  final _search = TextEditingController();
  int _category = 0;
  bool _showsMap = false;
  int _storesOnMap = 0;

  late final List<Widget> _stores = [
    StoreTile(
      name: 'Kanto Bakery',
      reward: 'Three free pandesal',
      points: 200,
      category: 'Food',
      distance: '350 m',
      canAfford: !_isGuest && _points >= 200,
      hasPromo: true,
      onTap: () {},
    ),
    StoreTile(
      name: 'Milky Tea House',
      reward: 'Free pearl add-on',
      points: 150,
      category: 'Drinks',
      distance: '400 m',
      canAfford: !_isGuest && _points >= 150,
      onTap: () {},
    ),
    StoreTile(
      name: 'Tambay Coffee',
      reward: 'Free size upgrade',
      points: 300,
      category: 'Drinks',
      distance: '550 m',
      canAfford: !_isGuest && _points >= 300,
      onTap: () {},
    ),
    StoreTile(
      name: 'Luntian Plants',
      reward: '10% off any pot',
      points: 400,
      category: 'Shops',
      distance: '700 m',
      canAfford: !_isGuest && _points >= 400,
      hasPromo: true,
      onTap: () {},
    ),
    StoreTile(
      name: 'Gupit Salon',
      reward: 'Free hair wash',
      points: 800,
      category: 'Beauty',
      distance: '850 m',
      canAfford: !_isGuest && _points >= 800,
      onTap: () {},
    ),
    StoreTile(
      name: 'Sari Books',
      reward: '15% off one book',
      points: 500,
      category: 'Shops',
      distance: '900 m',
      canAfford: !_isGuest && _points >= 500,
      onTap: () {},
    ),
    StoreTile(
      name: 'Pancit Corner',
      reward: 'Free iced tea',
      points: 250,
      category: 'Food',
      distance: '1.1 km',
      canAfford: !_isGuest && _points >= 250,
      onTap: () {},
    ),
    StoreTile(
      name: 'Bisikleta Shop',
      reward: 'Free tire check',
      points: 350,
      category: 'Services',
      distance: '1.2 km',
      canAfford: !_isGuest && _points >= 350,
      onTap: () {},
    ),
    StoreTile(
      name: 'Ceramica Studio',
      reward: '10% off a class',
      points: 900,
      category: 'Services',
      distance: '1.4 km',
      canAfford: !_isGuest && _points >= 900,
      onTap: () {},
    ),
    StoreTile(
      name: 'Nena Laundry',
      reward: 'Free fabric softener',
      points: 200,
      category: 'Services',
      distance: '1.6 km',
      canAfford: !_isGuest && _points >= 200,
      onTap: () {},
    ),
  ];

  late final List<StorePin> _pins = [
    StorePin(name: 'Kanto Bakery', position: const Offset(196, 305), onTap: () {}),
    StorePin(name: 'Milky Tea House', position: const Offset(128, 141), onTap: () {}),
    StorePin(name: 'Tambay Coffee', position: const Offset(302, 174), onTap: () {}),
    StorePin(name: 'Luntian Plants', position: const Offset(70, 380), onTap: () {}),
    StorePin(name: 'Gupit Salon', position: const Offset(48, 97), onTap: () {}),
    StorePin(name: 'Sari Books', position: const Offset(289, 420), onTap: () {}),
    StorePin(name: 'Pancit Corner', position: const Offset(240, 93), onTap: () {}),
    StorePin(name: 'Bisikleta Shop', position: const Offset(57, 250), onTap: () {}),
    StorePin(name: 'Ceramica Studio', position: const Offset(309, 289), onTap: () {}),
  ];

  String get _countLabel =>
      _showsMap ? '$_storesOnMap stores in this area' : '${_stores.length} stores, nearest first';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tabBarHeight = CurvedTabBar.heightOf(context);

    return Material(
      color: AppColors.white,
      child: Stack(
        children: [
          Column(
            children: [
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Stores', style: AppText.sheetTitle.copyWith(fontSize: 25)),
                                Text(_countLabel, style: AppText.detail),
                              ],
                            ),
                          ),
                          if (_isGuest)
                            SignUpButton(onPressed: () {})
                          else
                            PointsPill(points: _points, background: AppColors.warmCream),
                        ],
                      ),
                      const SizedBox(height: 12),
                      StoreSearchField(controller: _search, onChanged: (_) {}),
                    ],
                  ),
                ),
              ),
              CategoryFilter(
                labels: _categories,
                selected: _category,
                onSelected: (index) => setState(() => _category = index),
              ),
              Expanded(
                child: _showsMap
                    ? StoreMap(
                        pins: _pins,
                        onVisibleCountChanged: (count) => setState(() => _storesOnMap = count),
                        bottomInset: tabBarHeight + 88,
                      )
                    : _StoreList(stores: _stores, bottomPadding: tabBarHeight + 88),
              ),
            ],
          ),
          if (_stores.isEmpty) Center(child: _NoStoresCard(onClear: () {})),
          if (!_showsMap)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: tabBarHeight + 32,
              child: const IgnorePointer(child: _ListFade()),
            ),
          Positioned(
            right: 16,
            bottom: tabBarHeight + 20,
            child: ViewSwitchButton(
              showsMap: _showsMap,
              onTap: () => setState(() => _showsMap = !_showsMap),
            ),
          ),
        ],
      ),
    );
  }
}

class _StoreList extends StatelessWidget {
  const _StoreList({required this.stores, required this.bottomPadding});

  final List<Widget> stores;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(20, 0, 20, bottomPadding),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: stores.length,
      separatorBuilder: (_, _) =>
          const Divider(height: 1, thickness: 1, color: AppColors.softGreen),
      itemBuilder: (_, index) => stores[index],
    );
  }
}

class _ListFade extends StatelessWidget {
  const _ListFade();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x00FFFFFF), AppColors.white],
          stops: [0, 0.22],
        ),
      ),
    );
  }
}

class _NoStoresCard extends StatelessWidget {
  const _NoStoresCard({required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Color(0x380A434B), offset: Offset(0, 4), blurRadius: 16),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('No stores match', style: AppText.section),
          const SizedBox(height: 12),
          AppButton(
            label: 'Clear search and filters',
            height: 48,
            fontSize: 17,
            radius: 14,
            onPressed: onClear,
          ),
        ],
      ),
    );
  }
}

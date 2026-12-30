import 'package:material_ui/material_ui.dart';

import '../../data/models.dart';
import '../../data/sample_data.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_button.dart';
import '../../widgets/curved_tab_bar.dart';
import '../../widgets/points_header.dart';
import '../../widgets/store_tile.dart';
import 'category_filter.dart';
import 'store_details_screen.dart';
import 'store_map.dart';
import 'store_search_field.dart';
import 'view_switch_button.dart';

class StoresScreen extends StatefulWidget {
  const StoresScreen({super.key});

  @override
  State<StoresScreen> createState() => _StoresScreenState();
}

class _StoresScreenState extends State<StoresScreen> {
  final _search = TextEditingController();
  StoreCategory? _category;
  bool _showsMap = false;
  int _visibleOnMap = 0;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<Store> get _stores {
    return SampleData.stores.where((store) {
      final inCategory = _category == null || store.category == _category;
      return inCategory && store.matches(_search.text);
    }).toList();
  }

  void _clearFilters() {
    setState(() {
      _search.clear();
      _category = null;
    });
  }

  Future<void> _openStore(Store store) async {
    FocusManager.instance.primaryFocus?.unfocus();
    await openPage(context, StoreDetailsScreen(store: store));
  }

  String _countLabel(int count) {
    final noun = count == 1 ? 'store' : 'stores';
    return _showsMap ? '$count $noun in this area' : '$count $noun, nearest first';
  }

  @override
  Widget build(BuildContext context) {
    final stores = _stores;
    final tabBarHeight = CurvedTabBar.heightOf(context);

    return ColoredBox(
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
                                Text(
                                  _countLabel(_showsMap ? _visibleOnMap : stores.length),
                                  style: AppText.detail,
                                ),
                              ],
                            ),
                          ),
                          const PointsHeader(background: AppColors.warmCream),
                        ],
                      ),
                      const SizedBox(height: 12),
                      StoreSearchField(controller: _search, onChanged: (_) => setState(() {})),
                    ],
                  ),
                ),
              ),
              CategoryFilter(
                selected: _category,
                onSelected: (category) => setState(() => _category = category),
              ),
              Expanded(
                child: _showsMap
                    ? StoreMap(
                        stores: stores,
                        onStoreTap: _openStore,
                        onVisibleCountChanged: (count) {
                          setState(() => _visibleOnMap = count);
                        },
                        bottomInset: tabBarHeight + 88,
                      )
                    : _StoreList(
                        stores: stores,
                        onStoreTap: _openStore,
                        bottomPadding: tabBarHeight + 88,
                      ),
              ),
            ],
          ),
          if (stores.isEmpty) Center(child: _NoStoresCard(onClear: _clearFilters)),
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
  const _StoreList({required this.stores, required this.onStoreTap, required this.bottomPadding});

  final List<Store> stores;
  final ValueChanged<Store> onStoreTap;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(20, 0, 20, bottomPadding),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: stores.length,
      separatorBuilder: (_, _) =>
          const Divider(height: 1, thickness: 1, color: AppColors.softGreen),
      itemBuilder: (context, index) {
        final store = stores[index];
        return StoreTile(store: store, onTap: () => onStoreTap(store));
      },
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

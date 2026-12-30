import 'package:material_ui/material_ui.dart';

import '../../data/models.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_art.dart';

class StorePin extends StatelessWidget {
  const StorePin({super.key, required this.store, required this.onTap});

  static const width = 112.0;
  static const height = 64.0;
  static const tipOffset = 45.0;
  static const tipAlignment = Alignment(0, 2 * tipOffset / height - 1);

  static const _halo = [
    Shadow(color: AppColors.white, blurRadius: 3),
    Shadow(color: AppColors.white, blurRadius: 3),
    Shadow(color: AppColors.white, blurRadius: 3),
    Shadow(color: AppColors.white, blurRadius: 3),
  ];

  final Store store;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'See ${store.name}',
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: width,
          height: height,
          child: Column(
            children: [
              SizedBox(
                width: 40,
                height: 48,
                child: Stack(
                  children: [
                    const AppArt('map/store_pin', width: 40, height: 48),
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 7,
                      child: Text(
                        store.letter,
                        textAlign: TextAlign.center,
                        textScaler: TextScaler.noScaling,
                        style: AppText.cardTitle.copyWith(color: AppColors.white),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                store.name,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.visible,
                textScaler: TextScaler.noScaling,
                style: AppText.cardTitle.copyWith(fontSize: 13, height: 16 / 13, shadows: _halo),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

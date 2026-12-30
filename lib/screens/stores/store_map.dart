import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../data/models.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_art.dart';
import '../../widgets/app_icon.dart';
import 'store_pin.dart';

class StoreMap extends StatefulWidget {
  const StoreMap({
    super.key,
    required this.stores,
    required this.onStoreTap,
    required this.onVisibleCountChanged,
    required this.bottomInset,
  });

  final List<Store> stores;
  final ValueChanged<Store> onStoreTap;
  final ValueChanged<int> onVisibleCountChanged;
  final double bottomInset;

  @override
  State<StoreMap> createState() => _StoreMapState();
}

class _StoreMapState extends State<StoreMap> {
  static const _mapSize = Size(390, 556);
  static const _pinScale = 1.1043;
  static const _pinShift = 20.3;
  static const _userPosition = Offset(168, 342);
  static const _focusScale = 1.6;

  final _controller = TransformationController();
  Size _viewport = Size.zero;
  int _visibleCount = -1;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_reportVisibleStores);
    _reportAfterLayout();
  }

  @override
  void didUpdateWidget(StoreMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    _reportAfterLayout();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double get _baseScale =>
      math.max(_viewport.width / _mapSize.width, _viewport.height / _mapSize.height);

  Offset _pinPosition(MapPoint point) {
    return Offset(point.x * _pinScale - _pinShift, point.y * _pinScale) * _baseScale;
  }

  void _reportAfterLayout() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _reportVisibleStores();
    });
  }

  void _reportVisibleStores() {
    final area = Rect.fromPoints(
      _controller.toScene(Offset.zero),
      _controller.toScene(_viewport.bottomRight(Offset.zero)),
    );
    final count = widget.stores
        .map((store) => store.mapPoint)
        .nonNulls
        .where((point) => area.contains(_pinPosition(point)))
        .length;
    if (count == _visibleCount) return;
    _visibleCount = count;
    widget.onVisibleCountChanged(count);
  }

  void _centerOnUser() {
    final mapSize = _mapSize * _baseScale;
    final user = _userPosition * _baseScale * _focusScale;
    final x = (_viewport.width / 2 - user.dx).clamp(
      _viewport.width - mapSize.width * _focusScale,
      0.0,
    );
    final y = (_viewport.height / 2 - user.dy).clamp(
      _viewport.height - mapSize.height * _focusScale,
      0.0,
    );
    _controller.value = Matrix4.identity()
      ..translateByDouble(x, y, 0, 1)
      ..scaleByDouble(_focusScale, _focusScale, 1, 1);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        _viewport = constraints.biggest;
        final mapSize = _mapSize * _baseScale;

        return Stack(
          children: [
            InteractiveViewer(
              transformationController: _controller,
              constrained: false,
              minScale: 1,
              maxScale: 3,
              child: SizedBox.fromSize(
                size: mapSize,
                child: Stack(
                  children: [
                    const Positioned.fill(
                      child: AppArt(
                        'map/sample_map',
                        fit: BoxFit.fill,
                        label: 'Street map of the area',
                      ),
                    ),
                    Positioned(
                      left: _userPosition.dx * _baseScale - 24,
                      top: _userPosition.dy * _baseScale - 24,
                      child: _FixedSize(controller: _controller, child: const _UserDot()),
                    ),
                    for (final store in widget.stores)
                      if (store.mapPoint case final point?)
                        Positioned(
                          left: _pinPosition(point).dx - StorePin.width / 2,
                          top: _pinPosition(point).dy - StorePin.tipOffset,
                          child: _FixedSize(
                            controller: _controller,
                            alignment: StorePin.tipAlignment,
                            child: StorePin(store: store, onTap: () => widget.onStoreTap(store)),
                          ),
                        ),
                  ],
                ),
              ),
            ),
            Positioned(
              right: 16,
              bottom: widget.bottomInset,
              child: _LocationButton(onTap: _centerOnUser),
            ),
          ],
        );
      },
    );
  }
}

class _FixedSize extends StatelessWidget {
  const _FixedSize({
    required this.controller,
    required this.child,
    this.alignment = Alignment.center,
  });

  final TransformationController controller;
  final Widget child;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controller,
      child: child,
      builder: (context, matrix, child) {
        return Transform.scale(
          scale: 1 / matrix.getMaxScaleOnAxis(),
          alignment: alignment,
          child: child,
        );
      },
    );
  }
}

class _UserDot extends StatelessWidget {
  const _UserDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: const BoxDecoration(color: Color(0x262F7FD1), shape: BoxShape.circle),
      child: Container(
        width: 19,
        height: 19,
        decoration: BoxDecoration(
          color: const Color(0xFF2F7FD1),
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.white, width: 3),
        ),
      ),
    );
  }
}

class _LocationButton extends StatelessWidget {
  const _LocationButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Center on my location',
      child: Material(
        color: AppColors.white,
        shape: const CircleBorder(),
        elevation: 4,
        shadowColor: const Color(0x800A434B),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: const SizedBox.square(dimension: 48, child: Center(child: AppIcon('my_location'))),
        ),
      ),
    );
  }
}

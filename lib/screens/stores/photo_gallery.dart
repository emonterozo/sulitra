import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models.dart';
import '../../theme/app_colors.dart';
import '../../widgets/store_logo.dart';

class PhotoGallery extends StatefulWidget {
  const PhotoGallery({super.key, required this.store});

  final Store store;

  @override
  State<PhotoGallery> createState() => _PhotoGalleryState();
}

class _PhotoGalleryState extends State<PhotoGallery> {
  final _controller = PageController();
  int _index = 0;

  List<StorePhoto> get _photos => widget.store.photos;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showNext() {
    if (_photos.length < 2) return;
    _controller.animateToPage(
      (_index + 1) % _photos.length,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final placeholder = _PhotoPlaceholder(widget.store.letter);

    return AspectRatio(
      aspectRatio: 16 / 9,
      child: _photos.isEmpty
          ? placeholder
          : Stack(
              fit: StackFit.expand,
              children: [
                GestureDetector(
                  onTap: _showNext,
                  child: PageView(
                    controller: _controller,
                    onPageChanged: (index) => setState(() => _index = index),
                    children: [
                      for (final photo in _photos)
                        SvgPicture.asset(
                          photo.asset,
                          fit: BoxFit.cover,
                          semanticsLabel: photo.name,
                          placeholderBuilder: (_) => placeholder,
                          errorBuilder: (_, _, _) => placeholder,
                        ),
                    ],
                  ),
                ),
                const Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  height: 88,
                  child: IgnorePointer(child: _TopFade()),
                ),
                if (_photos.length > 1)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 12,
                    child: IgnorePointer(
                      child: Center(
                        child: _PhotoDots(count: _photos.length, selected: _index),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder(this.letter);

  final String letter;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.softGreen,
      child: Center(child: StoreLogo(letter, size: 96)),
    );
  }
}

class _TopFade extends StatelessWidget {
  const _TopFade();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x660A434B), Color(0x000A434B)],
        ),
      ),
    );
  }
}

class _PhotoDots extends StatelessWidget {
  const _PhotoDots({required this.count, required this.selected});

  final int count;
  final int selected;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Photo ${selected + 1} of $count',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
        decoration: BoxDecoration(
          color: AppColors.deepTeal,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            for (var i = 0; i < count; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                width: i == selected ? 20 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: i == selected ? AppColors.gold : AppColors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

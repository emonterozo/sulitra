import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../widgets/letter_tile.dart';

class LetterWheel extends StatelessWidget {
  const LetterWheel({
    super.key,
    required this.letters,
    required this.picked,
    required this.onLetterTap,
    required this.onSwipeStart,
    required this.onSwipeOver,
    required this.onSwipeEnd,
  });

  static const size = 232.0;
  static const _radius = 74.0;
  static const _touchRadius = 34.0;

  final List<String> letters;
  final List<int> picked;
  final ValueChanged<int> onLetterTap;
  final VoidCallback onSwipeStart;
  final ValueChanged<int> onSwipeOver;
  final VoidCallback onSwipeEnd;

  double get _tileSize => letters.length > 5 ? 52 : 60;

  Offset _positionOf(int index) {
    final angle = -math.pi / 2 + 2 * math.pi * index / letters.length;
    return Offset(size / 2 + _radius * math.cos(angle), size / 2 + _radius * math.sin(angle));
  }

  int? _letterAt(Offset position) {
    for (var i = 0; i < letters.length; i++) {
      if ((_positionOf(i) - position).distance <= _touchRadius) {
        return i;
      }
    }
    return null;
  }

  void _swipe(Offset position) {
    final letter = _letterAt(position);
    if (letter != null) onSwipeOver(letter);
  }

  void _tap(Offset position) {
    final letter = _letterAt(position);
    if (letter != null) onLetterTap(letter);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapUp: (details) => _tap(details.localPosition),
      onPanDown: (_) {},
      onPanStart: (details) {
        onSwipeStart();
        _swipe(details.localPosition);
      },
      onPanUpdate: (details) => _swipe(details.localPosition),
      onPanEnd: (_) => onSwipeEnd(),
      onPanCancel: () {},
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(color: AppColors.warmCream, shape: BoxShape.circle),
        child: CustomPaint(
          painter: _WordLinePainter([for (final index in picked) _positionOf(index)]),
          child: Stack(
            children: [
              for (final (index, letter) in letters.indexed)
                Positioned(
                  left: _positionOf(index).dx - _tileSize / 2,
                  top: _positionOf(index).dy - _tileSize / 2,
                  child: Semantics(
                    button: true,
                    selected: picked.contains(index),
                    onTap: () => onLetterTap(index),
                    child: LetterTile(
                      letter,
                      size: _tileSize,
                      fontSize: _tileSize > 52 ? 32 : 28,
                      radius: 16,
                      color: picked.contains(index) ? AppColors.teal : AppColors.white,
                      foreground: picked.contains(index) ? AppColors.white : AppColors.deepTeal,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WordLinePainter extends CustomPainter {
  const _WordLinePainter(this.points);

  final List<Offset> points;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (final point in points.skip(1)) {
      path.lineTo(point.dx, point.dy);
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.teal
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_WordLinePainter oldDelegate) {
    return oldDelegate.points != points;
  }
}

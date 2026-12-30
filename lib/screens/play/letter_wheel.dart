import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../widgets/letter_tile.dart';
import 'puzzle_game.dart';

class LetterWheel extends StatelessWidget {
  const LetterWheel({super.key, required this.game});

  static const size = 232.0;
  static const _radius = 74.0;
  static const _touchRadius = 34.0;

  final PuzzleGame game;

  double get _tileSize => game.order.length > 5 ? 52 : 60;

  Offset _positionOf(int letter) {
    final slot = game.order.indexOf(letter);
    final angle = -math.pi / 2 + 2 * math.pi * slot / game.order.length;
    return Offset(size / 2 + _radius * math.cos(angle), size / 2 + _radius * math.sin(angle));
  }

  int? _letterAt(Offset position) {
    for (final letter in game.order) {
      if ((_positionOf(letter) - position).distance <= _touchRadius) {
        return letter;
      }
    }
    return null;
  }

  void _swipe(Offset position) {
    final letter = _letterAt(position);
    if (letter != null) game.swipeOver(letter);
  }

  void _tap(Offset position) {
    final letter = _letterAt(position);
    if (letter != null) game.tapLetter(letter);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapUp: (details) => _tap(details.localPosition),
      onPanDown: (_) {},
      onPanStart: (details) {
        game.startSwipe();
        _swipe(details.localPosition);
      },
      onPanUpdate: (details) => _swipe(details.localPosition),
      onPanEnd: (_) => game.endSwipe(),
      onPanCancel: () {},
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(color: AppColors.warmCream, shape: BoxShape.circle),
        child: CustomPaint(
          painter: _WordLinePainter([for (final letter in game.picked) _positionOf(letter)]),
          child: Stack(
            children: [
              for (final letter in game.order)
                Positioned(
                  left: _positionOf(letter).dx - _tileSize / 2,
                  top: _positionOf(letter).dy - _tileSize / 2,
                  child: Semantics(
                    button: true,
                    selected: game.picked.contains(letter),
                    onTap: () => game.tapLetter(letter),
                    child: LetterTile(
                      game.puzzle.letters[letter],
                      size: _tileSize,
                      fontSize: _tileSize > 52 ? 32 : 28,
                      radius: 16,
                      color: game.picked.contains(letter) ? AppColors.teal : AppColors.white,
                      foreground: game.picked.contains(letter)
                          ? AppColors.white
                          : AppColors.deepTeal,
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

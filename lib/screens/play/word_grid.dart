import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../widgets/letter_tile.dart';
import 'puzzle_game.dart';

class WordGrid extends StatelessWidget {
  const WordGrid({super.key, required this.game});

  static const maxSize = 284.0;
  static const _gap = 6.0;
  static const _largestTile = 52.0;

  final PuzzleGame game;

  double get _tileSize {
    final count = max(game.puzzle.rows, game.puzzle.columns);
    final fitted = (maxSize - _gap * (count - 1)) / count;
    return min(_largestTile, fitted.floorToDouble());
  }

  @override
  Widget build(BuildContext context) {
    final tileSize = _tileSize;

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: _gap,
      children: [
        for (var row = 0; row < game.puzzle.rows; row++)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: _gap,
            children: [
              for (var column = 0; column < game.puzzle.columns; column++)
                _GridTile(
                  size: tileSize,
                  status: game.statusOf((row: row, column: column)),
                  letter: game.letterAt((row: row, column: column)),
                ),
            ],
          ),
      ],
    );
  }
}

class _GridTile extends StatelessWidget {
  const _GridTile({required this.size, required this.status, required this.letter});

  final double size;
  final CellStatus status;
  final String letter;

  @override
  Widget build(BuildContext context) {
    if (status == CellStatus.empty) {
      return SizedBox.square(dimension: size);
    }

    return LetterTile(
      letter,
      size: size,
      fontSize: size * 0.54,
      radius: size * 0.23,
      color: switch (status) {
        CellStatus.found => AppColors.gold,
        CellStatus.hinted => AppColors.softGreen,
        CellStatus.hidden || CellStatus.empty => AppColors.hiddenTile,
      },
    );
  }
}

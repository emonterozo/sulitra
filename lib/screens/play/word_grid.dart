import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../widgets/letter_tile.dart';

enum CellStatus { empty, hidden, hinted, found }

typedef CellStatusOf = CellStatus Function(int row, int column);
typedef CellLetterOf = String Function(int row, int column);

class WordGrid extends StatelessWidget {
  const WordGrid({
    super.key,
    required this.rows,
    required this.columns,
    required this.statusOf,
    required this.letterOf,
  });

  static const maxSize = 284.0;
  static const _gap = 6.0;
  static const _largestTile = 52.0;

  final int rows;
  final int columns;
  final CellStatusOf statusOf;
  final CellLetterOf letterOf;

  double get _tileSize {
    final count = max(rows, columns);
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
        for (var row = 0; row < rows; row++)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: _gap,
            children: [
              for (var column = 0; column < columns; column++)
                _GridTile(
                  size: tileSize,
                  status: statusOf(row, column),
                  letter: letterOf(row, column),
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

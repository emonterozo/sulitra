import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/bonus_jar.dart';
import '../../widgets/points_pill.dart';
import 'letter_wheel.dart';
import 'puzzle_action.dart';
import 'solved_card.dart';
import 'word_grid.dart';

class PuzzleScreen extends StatelessWidget {
  const PuzzleScreen({super.key});

  static const _isSolved = false;
  static const _grid = ['..R..', 'BREAD', 'E.D.E', 'A...A', 'R...R'];
  static const _found = ['..R..', 'B.E..', 'E.D..', 'A....', 'R....'];

  static CellStatus _statusOf(int row, int column) {
    if (_grid[row][column] == '.') return CellStatus.empty;
    final isFound = _isSolved || _found[row][column] != '.';
    return isFound ? CellStatus.found : CellStatus.hidden;
  }

  static String _letterOf(int row, int column) {
    return _statusOf(row, column) == CellStatus.found ? _grid[row][column] : '';
  }

  static const String _title = 'Level 12';
  static const List<String> _letters = ['B', 'D', 'R', 'E', 'A'];
  static const List<int> _picked = [0, 2, 3];
  static const String _currentWord = 'BRE';
  static const int _hints = 1;
  static const int _bonusWordCount = 4;
  static const String? _bonusWord = null;
  static const int _points = 640;
  static const int _puzzlePoints = 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepTeal,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const AppBackButton(color: AppColors.teal),
                    PointsPill(
                      points: _points,
                      background: AppColors.teal,
                      foreground: AppColors.white,
                      showUnit: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.topCenter,
                  child: SizedBox(
                    width: 366,
                    child: Column(
                      children: [
                        Text(_title, style: AppText.sheetTitle.copyWith(color: AppColors.white)),
                        const SizedBox(height: 22),
                        SizedBox(
                          height: WordGrid.maxSize,
                          child: Center(
                            child: WordGrid(
                              rows: _grid.length,
                              columns: _grid.first.length,
                              statusOf: _statusOf,
                              letterOf: _letterOf,
                            ),
                          ),
                        ),
                        if (_isSolved)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(8, 32, 8, 0),
                            child: SolvedCard(
                              message:
                                  'You earned 10 points. '
                                  '2 more levels give points today.',
                              nextLabel: 'Next level',
                              onNext: () {},
                              linkLabel: 'See stores',
                              onLinkTap: () {},
                            ),
                          )
                        else ...[
                          const SizedBox(height: 18),
                          _CurrentWord(_currentWord, bonusWord: _bonusWord),
                          const SizedBox(height: 14),
                          _buildControls(),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildControls() {
    return SizedBox(
      height: 262,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PuzzleAction(
                label: '$_bonusWordCount of 10',
                semanticLabel: 'Bonus words, $_bonusWordCount of 10',
                onTap: () {},
                child: BonusJar(count: _bonusWordCount, color: AppColors.white),
              ),
              const SizedBox(height: 14),
              PuzzleAction(
                label: 'Hint',
                badge: _hints,
                onTap: () {},
                child: const AppIcon('hint', color: AppColors.gold),
              ),
            ],
          ),
          Align(
            alignment: Alignment.topCenter,
            child: LetterWheel(
              letters: _letters,
              picked: _picked,
              onLetterTap: (_) {},
              onSwipeStart: () {},
              onSwipeOver: (_) {},
              onSwipeEnd: () {},
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ...[
                PuzzleAction(
                  label: 'Points',
                  color: _puzzlePoints > 0 ? AppColors.gold : AppColors.softGreen,
                  child: Text(
                    '+$_puzzlePoints',
                    textScaler: TextScaler.noScaling,
                    style: AppText.section.copyWith(letterSpacing: -0.5, color: AppColors.deepTeal),
                  ),
                ),
                const SizedBox(height: 14),
              ],
              PuzzleAction(
                label: 'Shuffle',
                onTap: () {},
                child: const AppIcon('shuffle', size: 22, color: AppColors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CurrentWord extends StatelessWidget {
  const _CurrentWord(this.word, {this.bonusWord});

  final String word;
  final String? bonusWord;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        height: 44,
        constraints: const BoxConstraints(minWidth: 84),
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: bonusWord == null ? AppColors.white : AppColors.softGreen,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          widthFactor: 1,
          child: Text(
            bonusWord != null
                ? '$bonusWord in the jar'
                : word.isEmpty
                ? '...'
                : word,
            style: AppText.section.copyWith(
              fontSize: 24,
              letterSpacing: bonusWord == null ? 3 : 0,
              color: AppColors.deepTeal,
            ),
          ),
        ),
      ),
    );
  }
}

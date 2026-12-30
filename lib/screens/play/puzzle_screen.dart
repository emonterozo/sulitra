import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../data/sample_data.dart';
import '../../navigation.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/app_sheet.dart';
import '../../widgets/bonus_jar.dart';
import '../../widgets/points_pill.dart';
import '../account/sign_up_screen.dart';
import 'bonus_jar_sheet.dart';
import 'hint_sheet.dart';
import 'letter_wheel.dart';
import 'puzzle_action.dart';
import 'puzzle_game.dart';
import 'solved_card.dart';
import 'streak_gift_sheet.dart';
import 'word_grid.dart';

class PuzzleScreen extends StatefulWidget {
  const PuzzleScreen({super.key, this.isDaily = false});

  final bool isDaily;

  @override
  State<PuzzleScreen> createState() => _PuzzleScreenState();
}

class _PuzzleScreenState extends State<PuzzleScreen> {
  late PuzzleGame _game;
  late int _level;
  late bool _isDaily = widget.isDaily;
  bool _isRewarded = false;
  int _earnedPoints = 0;
  int _bonusCount = 0;

  @override
  void initState() {
    super.initState();
    _startLevel();
  }

  @override
  void dispose() {
    _game.dispose();
    super.dispose();
  }

  void _startLevel() {
    final state = AppStateScope.read(context);
    _level = state.level;
    _isRewarded = false;
    _bonusCount = 0;
    _game = PuzzleGame(_isDaily ? SampleData.dailyPuzzle : state.puzzle)
      ..addListener(_addBonusWord)
      ..addListener(_rewardWhenSolved);
  }

  void _nextLevel() {
    final previous = _game;
    _isDaily = false;
    setState(_startLevel);
    previous.dispose();
  }

  Future<void> _addBonusWord() async {
    if (_game.bonusCount == _bonusCount) return;
    _bonusCount = _game.bonusCount;
    final isFull = AppStateScope.read(context).addBonusWord();
    if (isFull) await showAppSheet<void>(context, const BonusJarSheet.full());
  }

  String _solvedMessage(AppState state) {
    if (!state.isLoggedIn) {
      return "Sign up to earn points for rewards. You'll get "
          '${SampleData.welcomePoints} right away!';
    }
    if (_isDaily) {
      return 'You earned $_earnedPoints points. '
          'The next daily puzzle comes at midnight.';
    }
    const allEarned = 'You got all your points today! Keep playing for fun.';
    if (_earnedPoints == 0) return allEarned;
    final levelsLeft = state.levelsLeftWithPoints;
    final next = switch (levelsLeft) {
      0 => allEarned,
      1 => '1 more level gives points today.',
      _ => '$levelsLeft more levels give points today.',
    };
    return 'You earned $_earnedPoints points. $next';
  }

  Future<void> _rewardWhenSolved() async {
    if (!_game.isSolved || _isRewarded) return;
    _isRewarded = true;

    final state = AppStateScope.read(context);
    final result = _isDaily ? state.completeDailyPuzzle() : state.completeLevel();
    setState(() => _earnedPoints = result.points);
    if (!result.earnedGift) return;

    final keepPlaying = await showAppSheet<bool>(context, const StreakGiftSheet());
    if (!mounted) return;
    if (keepPlaying ?? false) {
      _nextLevel();
    } else {
      Navigator.of(context).pop();
    }
  }

  Future<void> _useHint() async {
    if (!_game.canRevealLetter) return;

    final state = AppStateScope.read(context);
    if (state.hints > 0) {
      state.useHint();
      _game.revealLetter();
      return;
    }

    final choice = await showAppSheet<HintChoice>(context, const HintSheet());
    if (!mounted || choice == null) return;
    if (choice == HintChoice.signUp) {
      await openPage<void>(context, const SignUpScreen());
      return;
    }
    if (choice == HintChoice.usePoints) state.buyHint();
    _game.revealLetter();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return Scaffold(
      backgroundColor: AppColors.deepTeal,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: ListenableBuilder(
            listenable: _game,
            builder: (context, _) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const AppBackButton(color: AppColors.teal),
                        if (state.isLoggedIn)
                          const PointsPill(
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
                            Text(
                              _isDaily ? 'Daily puzzle' : 'Level $_level',
                              style: AppText.sheetTitle.copyWith(color: AppColors.white),
                            ),
                            const SizedBox(height: 22),
                            SizedBox(
                              height: WordGrid.maxSize,
                              child: Center(child: WordGrid(game: _game)),
                            ),
                            if (_game.isSolved)
                              Padding(
                                padding: const EdgeInsets.fromLTRB(8, 32, 8, 0),
                                child: SolvedCard(
                                  message: _solvedMessage(state),
                                  nextLabel: _isDaily ? 'Play level ${state.level}' : 'Next level',
                                  onNext: _nextLevel,
                                  linkLabel: state.isLoggedIn ? 'See stores' : 'Sign up or log in',
                                  onLinkTap: () => state.isLoggedIn
                                      ? goToTab(context, AppTab.stores)
                                      : openPage<void>(context, const SignUpScreen()),
                                ),
                              )
                            else ...[
                              const SizedBox(height: 18),
                              _CurrentWord(_game.currentWord, bonusWord: _game.newBonusWord),
                              const SizedBox(height: 14),
                              _PuzzleControls(
                                game: _game,
                                points: !state.isLoggedIn
                                    ? null
                                    : _isDaily
                                    ? state.pointsForDailyPuzzle
                                    : state.pointsForNextLevel,
                                onHint: _useHint,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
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

class _PuzzleControls extends StatelessWidget {
  const _PuzzleControls({required this.game, required this.points, required this.onHint});

  final PuzzleGame game;
  final int? points;
  final VoidCallback onHint;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final bonusWords = state.bonusWords;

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
                label: '$bonusWords of ${SampleData.bonusWordsPerHint}',
                semanticLabel:
                    'Bonus words, $bonusWords of '
                    '${SampleData.bonusWordsPerHint}',
                onTap: () => showAppSheet<void>(context, BonusJarSheet(count: bonusWords)),
                child: BonusJar(count: bonusWords, color: AppColors.white),
              ),
              const SizedBox(height: 14),
              PuzzleAction(
                label: 'Hint',
                badge: state.hints,
                onTap: onHint,
                child: const AppIcon('hint', color: AppColors.gold),
              ),
            ],
          ),
          Align(
            alignment: Alignment.topCenter,
            child: LetterWheel(game: game),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (points != null) ...[
                PuzzleAction(
                  label: 'Points',
                  color: points! > 0 ? AppColors.gold : AppColors.softGreen,
                  child: Text(
                    '+$points',
                    textScaler: TextScaler.noScaling,
                    style: AppText.section.copyWith(letterSpacing: -0.5, color: AppColors.deepTeal),
                  ),
                ),
                const SizedBox(height: 14),
              ],
              PuzzleAction(
                label: 'Shuffle',
                onTap: game.shuffle,
                child: const AppIcon('shuffle', size: 22, color: AppColors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

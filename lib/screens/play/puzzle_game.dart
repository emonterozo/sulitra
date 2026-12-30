import 'dart:math';

import 'package:flutter/foundation.dart';

import '../../data/models.dart';

enum CellStatus { empty, hidden, hinted, found }

class PuzzleGame extends ChangeNotifier {
  PuzzleGame(this.puzzle, {Random? random})
    : _random = random ?? Random(),
      _found = {...puzzle.foundAtStart},
      _order = List.generate(puzzle.letters.length, (index) => index) {
    for (final placement in puzzle.words) {
      for (final (index, cell) in placement.cells.indexed) {
        _letters[cell] = placement.word[index];
      }
    }
  }

  final Puzzle puzzle;
  final Random _random;
  final Map<GridCell, String> _letters = {};
  final Set<String> _found;
  final Set<GridCell> _hinted = {};
  final Set<String> _bonusFound = {};
  String? _newBonusWord;
  List<int> _order;
  List<int> _picked = [];

  List<int> get order => _order;
  List<int> get picked => _picked;

  String get currentWord => _picked.map((i) => puzzle.letters[i]).join();

  int get bonusCount => _bonusFound.length;
  String? get newBonusWord => _newBonusWord;

  bool get isSolved => puzzle.words.every((w) => _found.contains(w.word));

  GridCell? get _nextHiddenCell {
    final hidden = _letters.keys.where((cell) => statusOf(cell) == CellStatus.hidden).toList()
      ..sort((a, b) {
        final byRow = a.row.compareTo(b.row);
        return byRow != 0 ? byRow : a.column.compareTo(b.column);
      });
    return hidden.firstOrNull;
  }

  bool get canRevealLetter => _nextHiddenCell != null;

  CellStatus statusOf(GridCell cell) {
    if (!_letters.containsKey(cell)) return CellStatus.empty;
    final isFound = puzzle.words.any((w) => _found.contains(w.word) && w.cells.contains(cell));
    if (isFound) return CellStatus.found;
    return _hinted.contains(cell) ? CellStatus.hinted : CellStatus.hidden;
  }

  String letterAt(GridCell cell) {
    return switch (statusOf(cell)) {
      CellStatus.found || CellStatus.hinted => _letters[cell]!,
      CellStatus.empty || CellStatus.hidden => '',
    };
  }

  void tapLetter(int letter) {
    _newBonusWord = null;
    if (_picked.lastOrNull == letter) {
      _picked = _picked.sublist(0, _picked.length - 1);
    } else if (!_picked.contains(letter)) {
      _picked = [..._picked, letter];
      if (!_acceptWord(waitsForLonger: true) && _picked.length == puzzle.letters.length) {
        _picked = [];
      }
    }
    notifyListeners();
  }

  void startSwipe() {
    _newBonusWord = null;
    _picked = [];
    notifyListeners();
  }

  void swipeOver(int letter) {
    if (_picked.length > 1 && _picked[_picked.length - 2] == letter) {
      _picked = _picked.sublist(0, _picked.length - 1);
      notifyListeners();
    } else if (!_picked.contains(letter)) {
      _picked = [..._picked, letter];
      notifyListeners();
    }
  }

  void endSwipe() {
    if (!_acceptWord()) _picked = [];
    notifyListeners();
  }

  void shuffle() {
    _newBonusWord = null;
    final next = [..._order]..shuffle(_random);
    _order = listEquals(next, _order) ? [..._order.skip(1), _order.first] : next;
    _picked = [];
    notifyListeners();
  }

  void revealLetter() {
    final cell = _nextHiddenCell;
    if (cell == null) return;
    _hinted.add(cell);
    notifyListeners();
  }

  bool _acceptWord({bool waitsForLonger = false}) {
    final word = currentWord;
    final words = [
      for (final placement in puzzle.words)
        if (!_found.contains(placement.word)) placement.word,
    ];
    final bonusWords = puzzle.bonusWords.difference(_bonusFound);

    bool isStartOfLonger(Iterable<String> list) {
      return waitsForLonger && list.any((w) => w.length > word.length && w.startsWith(word));
    }

    if (words.contains(word) && !isStartOfLonger(words)) {
      _found.add(word);
      _picked = [];
      return true;
    }
    if (bonusWords.contains(word) && !isStartOfLonger(words) && !isStartOfLonger(bonusWords)) {
      _bonusFound.add(word);
      _newBonusWord = word;
      _picked = [];
      return true;
    }
    return false;
  }
}

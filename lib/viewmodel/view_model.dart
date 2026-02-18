import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:memory_game/data/models/memory_card_model.dart';

class GameProvider extends ChangeNotifier {
  List<MemoryCardModel> cards = [];
  MemoryCardModel? firstCard;
  MemoryCardModel? secondCard;
  Timer? gameTimer;

  int secondsPassed = 0;
  bool gameRunning = false;
  int matchedPairs = 0;

  GameProvider(List<String> icons) {
    _generateCards(icons);
  }

  void _generateCards(List<String> contents) {
    cards = [];
    int id = 0;

    for (var icon in contents) {
      cards.add(MemoryCardModel(id: id, content: icon));
      cards.add(MemoryCardModel(id: id, content: icon));
      id++;
    }
    cards.shuffle();
  }

  void flipCard(int index) {
    if (firstCard != null && secondCard != null) return;
    if (cards[index].isFlipped || cards[index].isMatched) return;

    cards[index].isFlipped = true;

    if (!gameRunning) startTimer();

    if (firstCard == null) {
      firstCard = cards[index];
    } else {
      secondCard = cards[index];
      _checkMatch();
    }

    notifyListeners();
  }

  void _checkMatch() {
    if (firstCard!.id == secondCard!.id) {
      firstCard!.isMatched = true;
      secondCard!.isMatched = true;
      matchedPairs++;
      _reset();
    } else {
      Future.delayed(const Duration(milliseconds: 500), () {
        firstCard!.isFlipped = false;
        secondCard!.isFlipped = false;
        _reset();
        notifyListeners();
      });
    }

    if (matchedPairs == cards.length ~/ 2) stopTimer();
  }

  void _reset() {
    firstCard = null;
    secondCard = null;
  }

  void startTimer() {
    if (gameRunning) return;

    gameRunning = true;

    gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      secondsPassed++;
      notifyListeners();
    });
  }

  void stopTimer() {
    gameRunning = false;
    gameTimer?.cancel();
  }

  void restart(List<String> icons) {
    stopTimer();
    secondsPassed = 0;
    matchedPairs = 0;
    gameRunning = false;
    firstCard = null;
    secondCard = null;

    _generateCards(icons);
    notifyListeners();
  }
}

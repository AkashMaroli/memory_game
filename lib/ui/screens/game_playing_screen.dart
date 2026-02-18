import 'package:flutter/material.dart';
import 'package:memory_game/core/constants/app_colors.dart';
import 'package:memory_game/core/constants/app_texts.dart';
import 'package:memory_game/data/models/memory_card_model.dart';
import 'package:memory_game/viewmodel/view_model.dart';
import 'package:provider/provider.dart';

class GamePlayingScreen extends StatelessWidget {
  GamePlayingScreen({super.key});

  final List<String> gameIcons = ["🍎", "🚗", "🐶", "⚽", "🎧", "📚"];

  @override
  Widget build(BuildContext context) {
    final game = Provider.of<GameProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.bgLight,
      appBar: appBarItems(context,game),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Column(
          children: [
            timerWidget(game, context),
            SizedBox(height: 5),
            listOfCards(game),
          ],
        ),
      ),
    );
  }

  AppBar appBarItems(BuildContext context, GameProvider game) {
    return AppBar(
      backgroundColor: AppColors.bgLight,
      leading: IconButton(
        onPressed: () {
          Navigator.pop(context);
          game.restart(gameIcons);
        },
        icon: const Icon(Icons.close),
      ),
      title: const Text('Matchmaker'),
      centerTitle: true,
    );
  }
 
 
  // ----------------- Card Grid ------------------
  Widget listOfCards(GameProvider game) {
    return Expanded(
      child: GridView.builder(
        itemCount: game.cards.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 2.5 / 3,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => onCardTap(context, game, index),
            child: buildCard(game.cards[index]),
          );
        },
      ),
    );
  }

  Widget buildCard(MemoryCardModel card) {
    return Card(
      color:
          card.isFlipped || card.isMatched
              ? AppColors.appPrimaryColorDark
              : AppColors.appSecondaryColorLight,
      child: Center(
        child:
            card.isFlipped || card.isMatched
                ? Text(card.content, style: const TextStyle(fontSize: 24))
                : const SizedBox(),
      ),
    );
  }

  // ---------------- Timer + Match UI ----------------
  Widget timerWidget(GameProvider game, BuildContext context) {
    return Container(
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.appPrimaryColorDark,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        spacing: 2,
        children: [
          Text("Time", style: AppTexts.appTexSubtHeading),
          Text(
            formatDuration(game.secondsPassed),
            style: AppTexts.appTexSubtHeading,
          ),
          Container(color: AppColors.bgDark, width: 1, height: 15),
          Text("Matched", style: AppTexts.appTexSubtHeading),
          Text("${game.matchedPairs}", style: AppTexts.appTexSubtHeading),
        ],
      ),
    );
  }

  // ------------ Card Tap + Win Check --------------
  void onCardTap(BuildContext context, GameProvider game, int index) {
    game.flipCard(index);

    if (game.matchedPairs == game.cards.length ~/ 2) {
      Future.delayed(const Duration(milliseconds: 300), () {
        showWinPopup(context, game);
      });
    }  
  }

  void showWinPopup(BuildContext context, GameProvider game) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (_) => AlertDialog(
            title: const Text("🎉 Game Complete!"),
            content: Text(
              "You matched all pairs in ${formatDuration(game.secondsPassed)}",
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  game.restart(gameIcons);
                },
                child: const Text("Restart"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text("Exit"),
              ),
            ],
          ),
    );
  }

  // ------------ Time Formatting --------------
  String formatDuration(int totalSeconds) {
    int h = (totalSeconds % 86400) ~/ 3600;
    int m = (totalSeconds % 3600) ~/ 60;
    int s = totalSeconds % 60;

    return "${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
  }
}

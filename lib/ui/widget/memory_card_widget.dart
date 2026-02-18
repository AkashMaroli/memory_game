import 'package:flutter/material.dart';
import 'package:memory_game/data/models/memory_card_model.dart';

class MemoryCardWidget extends StatelessWidget {
  final MemoryCardModel card;
  final VoidCallback onTap;

  const MemoryCardWidget({
    super.key,
    required this.card,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: card.isFlipped || card.isMatched
              ? Colors.white
              : Colors.blueAccent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: card.isFlipped || card.isMatched
            ? Text(
                card.content,
                style: const TextStyle(fontSize: 26),
              )
            : const SizedBox(),
      ),
    );
  }
}

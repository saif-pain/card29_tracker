import 'package:flutter/material.dart';
import '../models/card_model.dart';

class CardTile extends StatelessWidget {
  final GameCard card;
  final VoidCallback onTap;

  const CardTile({
    super.key,
    required this.card,
    required this.onTap,
  });

  Color getCardColor() {
    if (card.suit == '♥' || card.suit == '♦') {
      return Colors.red;
    } else {
      return Colors.black87;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cardColor = getCardColor();

    return GestureDetector(
      onTap: () {
        card.played = !card.played;
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: 58,
        height: 76,
        decoration: BoxDecoration(
          color: card.played ? Colors.grey.shade500 : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: cardColor,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              blurRadius: 6,
              offset: const Offset(0, 3),
              color: const Color.fromARGB(255, 45, 132, 203),
            ),
          ],
        ),
        child: Opacity(
          opacity: card.played ? 0.45 : 1,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                card.rank,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: cardColor,
                  decoration:
                      card.played ? TextDecoration.lineThrough : null,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                card.suit,
                style: TextStyle(
                  fontSize: 18,
                  color: cardColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
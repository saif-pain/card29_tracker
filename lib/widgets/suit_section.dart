import 'package:flutter/material.dart';
import '../models/card_model.dart';
import 'card_tile.dart';

class SuitSection extends StatelessWidget {
  final String suit;
  final bool isTrump;
  final List<GameCard> cards;
  final VoidCallback onTap;

  const SuitSection({super.key, required this.suit, required this.isTrump, required this.cards, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('$suit Suit', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(width: 8),
                if (isTrump) const Chip(label: Text('TRUMP')),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: cards.map((c) => CardTile(card: c, onTap: onTap)).toList(),
            )
          ],
        ),
      ),
    );
  }
}
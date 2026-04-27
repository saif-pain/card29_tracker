import 'package:flutter/material.dart';
import '../data/card_data.dart';
import '../models/card_model.dart';
import '../widgets/suit_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<GameCard> cards = buildCards();
  String trump = '♥';

  void resetGame() {
    setState(() {
      cards = buildCards();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('29 Card Game Tracker'),
        centerTitle: true,
        actions: [
          IconButton(onPressed: resetGame, icon: const Icon(Icons.refresh))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Card(
              child: ListTile(
                title: const Text('Select Trump'),
                trailing: DropdownButton<String>(
                  value: trump,
                  underline: const SizedBox(),
                  items: suits.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                  onChanged: (v) => setState(() => trump = v!),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: suits.map((suit) {
                  final suitCards = cards.where((c) => c.suit == suit).toList();
                  return SuitSection(
                    suit: suit,
                    isTrump: suit == trump,
                    cards: suitCards,
                    onTap: () => setState(() {}),
                  );
                }).toList(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
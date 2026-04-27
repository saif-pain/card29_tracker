import '../models/card_model.dart';

List<String> suits = ['♠', '♥', '♦', '♣'];
List<String> ranks = ['J', '9', 'A', '10', 'K', 'Q', '8', '7'];

List<GameCard> buildCards() {
  List<GameCard> list = [];
  for (final suit in suits) {
    for (final rank in ranks) {
      list.add(GameCard(suit: suit, rank: rank));
    }
  }
  return list;
}
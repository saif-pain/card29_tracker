class GameCard {
  final String suit;
  final String rank;
  bool played;

  GameCard({required this.suit, required this.rank, this.played = false});
}
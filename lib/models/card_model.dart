enum CardType { truth, dare, penalty }

class GameCard {
  final String content;
  final CardType type;
  final String emoji;

  const GameCard({
    required this.content,
    required this.type,
    required this.emoji,
  });
}

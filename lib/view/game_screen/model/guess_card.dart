class GuessCard {
  GuessCard({required this.card, required this.riddle});

  final String? card;
  static const String cardKey = "card";

  final String? riddle;
  static const String riddleKey = "riddle";
  bool flipped = false;

  GuessCard copyWith({String? card, String? riddle}) {
    return GuessCard(card: card ?? this.card, riddle: riddle ?? this.riddle);
  }

  factory GuessCard.fromJson(Map<String, dynamic> json) {
    return GuessCard(card: json[cardKey], riddle: json[riddleKey]);
  }

  Map<String, dynamic> toJson() => {cardKey: card, riddleKey: riddle};

  factory GuessCard.fromMap(Map<String, dynamic> map) {
    return GuessCard(
      card: map[cardKey] as String,
      riddle: map[riddleKey] as String,
    );
  }
}

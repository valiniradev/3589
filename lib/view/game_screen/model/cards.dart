import 'package:chicknguess/view/game_screen/model/guess_card.dart' show GuessCard;

class Cards {
    Cards({
        required this.cards,
    });

    final List<GuessCard> cards;
    static const String cardsKey = "cards";
    

    Cards copyWith({
        List<GuessCard>? cards,
    }) {
        return Cards(
            cards: cards ?? this.cards,
        );
    }

    factory Cards.fromJson(Map<String, dynamic> json){ 
        return Cards(
            cards: json["cards"] == null ? [] : List<GuessCard>.from(json["cards"]!.map((x) => GuessCard.fromJson(x))),
        );
    }

    Map<String, dynamic> toJson() => {
        "cards": cards.map((x) => x.toJson()).toList(),
    };

}
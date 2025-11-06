// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'game_bloc.dart';

class GameState extends Equatable {
  final int level;
  final String cardBg;
  final double balance;
  final int day;
  final int solvedMysteryCountPerGame;
  const GameState({
    this.level = 0,
    this.cardBg = Assets.backCardOne,
    this.balance = 0,
    this.day = 0,
    this.solvedMysteryCountPerGame = 0,
  });

  @override
  List<Object> get props => [
    level,
    cardBg,
    balance,
    day,
    solvedMysteryCountPerGame,
  ];

  GameState copyWith({
    int? level,
    String? cardBg,
    double? balance,
    int? day,
    int? solvedMysteryCountPerGame,
  }) {
    return GameState(
      level: level ?? this.level,
      cardBg: cardBg ?? this.cardBg,
      balance: balance ?? this.balance,
      day: day ?? this.day,
      solvedMysteryCountPerGame: solvedMysteryCountPerGame ?? this.solvedMysteryCountPerGame,
    );
  }
}

final class GameInitial extends GameState {}

part of 'game_bloc.dart';

sealed class GameEvent extends Equatable {
  const GameEvent();

  @override
  List<Object> get props => [];
}
class InitialGameEvent extends GameEvent{}

class LevelEvent extends GameEvent {
  final int levelValue;

  const LevelEvent({required this.levelValue});
}

class BalanceUpdateEvent extends GameEvent {
  final double value;
  final bool plus;

  const BalanceUpdateEvent({required this.value, required this.plus});
}

class CardBgEvent extends GameEvent {
  final String bgValue;

  const CardBgEvent({required this.bgValue});
}

class SolvedPerGameEvent extends GameEvent {
  final int solvedValue;

  const SolvedPerGameEvent({required this.solvedValue});
}

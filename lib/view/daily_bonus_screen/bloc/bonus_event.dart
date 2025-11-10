part of 'bonus_bloc.dart';

sealed class BonusEvent extends Equatable {
  const BonusEvent();

  @override
  List<Object> get props => [];
}

class InitEvent extends BonusEvent {}

class ResetAvailableEvent extends BonusEvent {}
class TapEvent extends BonusEvent {}

class CardSkinEvent extends BonusEvent {
  final String cardSkin;

  const CardSkinEvent({required this.cardSkin});
}

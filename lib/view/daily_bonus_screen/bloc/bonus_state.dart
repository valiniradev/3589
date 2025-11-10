// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'bonus_bloc.dart';

class BonusState extends Equatable {
  const BonusState({
    this.countDays = 0,
    this.available = false,
    this.countTaps = 0,
  });
  final int countDays;
  final int countTaps;
  final bool available;

  @override
  List<Object> get props => [available, countDays, countTaps];

  

  BonusState copyWith({
    int? countDays,
    int? countTaps,
    bool? available,
  }) {
    return BonusState(
      countDays: countDays ?? this.countDays,
      countTaps: countTaps ?? this.countTaps,
      available: available ?? this.available,
    );
  }
}

final class BonusInitial extends BonusState {}

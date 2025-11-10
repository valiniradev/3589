// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'achievements_bloc.dart';

class AchievementsState extends Equatable {
  const AchievementsState({
    this.dailyDigger = false,
    this.eggCracker = false,
    this.beginnerLuck = false,
  });
  final bool dailyDigger;
  final bool eggCracker;
  final bool beginnerLuck;

  @override
  List<Object> get props => [dailyDigger, eggCracker, beginnerLuck];

  AchievementsState copyWith({
    bool? dailyDigger,
    bool? eggCracker,
    bool? beginnerLuck,
  }) {
    return AchievementsState(
      dailyDigger: dailyDigger ?? this.dailyDigger,
      eggCracker: eggCracker ?? this.eggCracker,
      beginnerLuck: beginnerLuck ?? this.beginnerLuck,
    );
  }
}

final class AchievementsInitial extends AchievementsState {}

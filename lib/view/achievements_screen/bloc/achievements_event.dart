part of 'achievements_bloc.dart';

class AchievementsEvent extends Equatable {
  const AchievementsEvent();

  @override
  List<Object> get props => [];
}

class AchievementsInitEvent extends AchievementsEvent {}

class DailyDiggerEvent extends AchievementsEvent {
  final bool value;

  const DailyDiggerEvent({required this.value});
}

class EggCrackerEvent extends AchievementsEvent {
  final bool value;

  const EggCrackerEvent({required this.value});
}

class BeginnerLuckEvent extends AchievementsEvent {
  final bool value;

  const BeginnerLuckEvent({required this.value});
}

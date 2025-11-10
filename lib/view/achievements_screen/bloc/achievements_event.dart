part of 'achievements_bloc.dart';

class AchievementsEvent extends Equatable {
  const AchievementsEvent();

  @override
  List<Object> get props => [];
}

class AchievementsInitEvent extends AchievementsEvent {}

class DailyDiggerEvent extends AchievementsEvent {}

class EggCrackerEvent extends AchievementsEvent {}

class BeginnerLuckEvent extends AchievementsEvent {}

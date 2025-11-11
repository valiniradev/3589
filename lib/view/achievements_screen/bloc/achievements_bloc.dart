import 'package:bloc/bloc.dart';
import 'package:chicknguess/repositories/achievements_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'achievements_event.dart';
part 'achievements_state.dart';

class AchievementsBloc extends Bloc<AchievementsEvent, AchievementsState> {
  final SharedPreferences prefs;
  late AchievementsRepository _achievementsRepository;
  AchievementsBloc({required this.prefs}) : super(AchievementsInitial()) {
    _achievementsRepository = AchievementsRepository(preferences: prefs);
    on<AchievementsInitEvent>(_onAchievementsInitial);
    add(AchievementsInitEvent());
    on<DailyDiggerEvent>(_onDailyDiggerEvent);
    on<BeginnerLuckEvent>(_onBeginnerLuckEvent);
    on<EggCrackerEvent>(_onEggCrackerEvent);
  }

  _onAchievementsInitial(
    AchievementsInitEvent event,
    Emitter<AchievementsState> emit,
  ) {
    final dailyDigger = _achievementsRepository.getDailyDigger();
    final beginnerLuck = _achievementsRepository.getBeginnerLuck();
    final eggCracker = _achievementsRepository.getEggCracker();

    emit(
      state.copyWith(
        beginnerLuck: beginnerLuck,
        dailyDigger: dailyDigger,
        eggCracker: eggCracker,
      ),
    );
  }

  _onBeginnerLuckEvent(
    BeginnerLuckEvent event,
    Emitter<AchievementsState> emit,
  ) async {
    await _achievementsRepository.setBeginnerLuck(event.value);
    emit(state.copyWith(beginnerLuck: event.value));
  }

  _onEggCrackerEvent(
    EggCrackerEvent event,
    Emitter<AchievementsState> emit,
  ) async {
    await _achievementsRepository.setEggCracker(event.value);
    emit(state.copyWith(eggCracker: event.value));
  }

  _onDailyDiggerEvent(
    DailyDiggerEvent event,
    Emitter<AchievementsState> emit,
  ) async {
    await _achievementsRepository.setDailyDigger(event.value);
    emit(state.copyWith(dailyDigger: event.value));
  }
}

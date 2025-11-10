// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:bloc/bloc.dart';
import 'package:chicknguess/repositories/achievements_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:chicknguess/repositories/bonus_repository.dart';

part 'bonus_event.dart';
part 'bonus_state.dart';

class BonusBloc extends Bloc<BonusEvent, BonusState> {
  final SharedPreferences prefs;
  late BonusRepository _dailyBonusRepository;
  late AchievementsRepository _achievementsRepository;

  BonusBloc({required this.prefs}) : super(BonusInitial()) {
    _dailyBonusRepository = BonusRepository(preferences: prefs);
    _achievementsRepository = AchievementsRepository(preferences: prefs);
    on<InitEvent>(_onInitialBonus);
    add(InitEvent());
    on<ResetAvailableEvent>(_onResetAvailableEvent);
    on<TapEvent>(_onTapEvent);
  }

  _onInitialBonus(InitEvent event, Emitter<BonusState> emit) async {
    final DateTime? lastTimestamp = await _dailyBonusRepository
        .loadLastTimestamp();
    final now = DateTime.now();

    if (lastTimestamp != null && now.difference(lastTimestamp).inDays >= 1) {
      add(ResetAvailableEvent());
      return;
    }
    if (lastTimestamp == null) {
      final bool canClaimBonus = _canSetBonus(lastTimestamp);
      await _dailyBonusRepository.setLastTimestamp(DateTime.now());
      emit(state.copyWith(available: canClaimBonus, countDays: 0));
    }
  }

  _onResetAvailableEvent(_, Emitter<BonusState> emit) async {
    int daysCount = _dailyBonusRepository.getDaysCount();
    if (daysCount == 7) {
      _achievementsRepository.setSevenCountStartGame();
    }
    if (daysCount == 30) {
      daysCount = 0;
    }
    daysCount++;
    await _dailyBonusRepository.setLastTimestamp(DateTime.now());
    await _dailyBonusRepository.savePlusOneDayCount(daysCount);
    await _dailyBonusRepository.saveOneTapCount(0);
    emit(state.copyWith(available: true, countDays: daysCount, countTaps: 0));
  }

  _onTapEvent(_, Emitter<BonusState> emit) async {
    await _dailyBonusRepository.saveOneTapCount(2);
    emit(state.copyWith(countTaps: 2));
  }

  bool _canSetBonus(DateTime? lastTimestamp) {
    if (lastTimestamp == null) return true;
    final now = DateTime.now();
    final difference = now.difference(lastTimestamp).inDays;
    return difference == 1;
  }
}

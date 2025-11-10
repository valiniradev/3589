import 'package:bloc/bloc.dart';
import 'package:chicknguess/repositories/game_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart'
    show SharedPreferences;

import '../../../app_core/desing/assets.dart' show Assets;
import '../../../repositories/balance_repository.dart';

part 'game_event.dart';
part 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  final SharedPreferences _prefs;
  late BalanceRepository _balanceRepository;
  late GameRepository _gameRepository;
  GameBloc({required SharedPreferences prefs})
    : _prefs = prefs,
      super(GameInitial()) {
    _balanceRepository = BalanceRepository(preferences: _prefs);
    _gameRepository = GameRepository(preferences: _prefs);
    on<InitialGameEvent>(_onInitialGameEvent);
    add(InitialGameEvent());
    on<LevelEvent>(_onLevelEvent);
    on<CardBgEvent>(_onCardBgEvent);
    on<BalanceUpdateEvent>(_onBalanceUpdateEvent);
  }

  _onInitialGameEvent(InitialGameEvent event, Emitter<GameState> emit) {
    final balance = _balanceRepository.getBalance();
    final level = _gameRepository.getLevel();
    final cardBgSkin = _gameRepository.getCardBgSkin();

    emit(
      state.copyWith(
        balance: balance,
        level: level,
        cardBg: cardBgSkin,
        // add current  day logic
      ),
    );
  }

  _onLevelEvent(LevelEvent event, Emitter<GameState> emit) async {
    await _gameRepository.updateLevel(event.levelValue);
    emit(state.copyWith(level: event.levelValue));
  }

  _onCardBgEvent(CardBgEvent event, Emitter<GameState> emit) async {
    await _gameRepository.updateBgSkin(event.bgValue);
    emit(state.copyWith(cardBg: event.bgValue));
  }

  _onBalanceUpdateEvent(
    BalanceUpdateEvent event,
    Emitter<GameState> emit,
  ) async {
    await _balanceRepository.updateBalance(
      value: event.value,
      plus: event.plus,
    );
    final currentBalance = _balanceRepository.getBalance();
    emit(state.copyWith(balance: currentBalance));
  }
}

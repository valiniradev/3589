import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../repositories/balance_repository.dart' show BalanceRepository;
import '../../../repositories/profile_repository.dart' show ProfileRepository;

part 'acoount_event.dart';
part 'account_state.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  final SharedPreferences prefs;
  late ProfileRepository _accountRepository;
  late BalanceRepository _coinsRepository;
  AccountBloc({required this.prefs}) : super(AccountState()) {
    _accountRepository = ProfileRepository(preferences: prefs);
    _coinsRepository = BalanceRepository(preferences: prefs);
    on<AccountInitialEvent>(_onProfileInit);
    add(AccountInitialEvent());
    on<ImageEvent>(_onImageAccount);
    on<NameEvent>(_onNameAccount);
  }

  _onImageAccount(
    ImageEvent event,
    Emitter<AccountState> emit,
  ) async {
    await _accountRepository.setUserImage(event.image);
    emit(state.copyWith(image: event.image));
  }

  _onNameAccount(
    NameEvent event,
    Emitter<AccountState> emit,
  ) async {
    await _accountRepository.setUserName(event.name);
    emit(state.copyWith(name: event.name));
  }

  _onProfileInit(_, Emitter<AccountState> emit) {
    final accNameRes = _accountRepository.getUserName();
    final accImageRes = _accountRepository.getUserImage();
    final coins = _coinsRepository.getBalance();

    if (accNameRes != null && accNameRes.isNotEmpty) {
      emit(state.copyWith(name: accNameRes));
    }
    if (accImageRes != null && accImageRes.isNotEmpty) {
      emit(state.copyWith(image: accImageRes));
    }
    emit(state.copyWith(coinsBalance: coins));
  }
}

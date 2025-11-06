// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'account_bloc.dart';

class AccountState extends Equatable {
  const AccountState({
    this.name = 'Username',
    this.image = '',
    this.coinsBalance = 0.0,
  });
  final String name;
  final String image;
  final double coinsBalance;
  @override
  List<Object> get props => [name, image, coinsBalance];

  AccountState copyWith({
    String? name,
    String? image,
    double? coinsBalance,
  }) {
    return AccountState(
      name: name ?? this.name,
      image: image ?? this.image,
      coinsBalance: coinsBalance ?? this.coinsBalance,
    );
  }
}

final class ProfileInitial extends AccountState {}

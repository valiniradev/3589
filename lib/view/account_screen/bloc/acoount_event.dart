part of 'account_bloc.dart';

class AccountEvent extends Equatable {
  const AccountEvent();

  @override
  List<Object> get props => [];
}
class AccountInitialEvent extends AccountEvent{}

class ImageEvent extends AccountEvent {
  final String image;

  const ImageEvent({required this.image});
}

class NameEvent extends AccountEvent {
  final String name;

  const NameEvent({required this.name});
}

part of 'users_bloc.dart';

@immutable
abstract class UsersEvent extends Equatable {
  const UsersEvent();

  @override
  List<Object> get props => [];
}

class FetchUsers extends UsersEvent {}

class FetchUserById extends UsersEvent {
  final int userId;

  const FetchUserById({required this.userId});

  @override
  List<Object> get props => [userId];
}

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:bloc_test/model/user.dart';
import 'package:bloc_test/service/api_service.dart';

part 'users_event.dart';
part 'users_state.dart';

class UsersBloc extends Bloc<UsersEvent, UsersState> {
  final ApiService apiService;

  UsersBloc({required this.apiService}) : super(UsersInitial()) {
    on<FetchUsers>(_onFetchUsers);
    on<FetchUserById>(_onFetchUserById);
  }

  Future<void> _onFetchUsers(FetchUsers event, Emitter<UsersState> emit) async {
    emit(UsersLoading());

    try {
      final users = await apiService.getUsers();
      emit(UsersLoaded(users: users));
    } catch (e) {
      emit(UsersError(message: e.toString()));
    }
  }

  Future<void> _onFetchUserById(
    FetchUserById event,
    Emitter<UsersState> emit,
  ) async {
    emit(UsersLoading());

    try {
      final user = await apiService.getUserById(event.userId);
      emit(UserLoaded(user: user));
    } catch (e) {
      emit(UsersError(message: e.toString()));
    }
  }
}

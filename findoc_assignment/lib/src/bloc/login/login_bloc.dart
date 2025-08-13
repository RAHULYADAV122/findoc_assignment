import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_event.dart';
import 'login_state.dart';
import '../../repository/auth_repository.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository authRepository;
  LoginBloc(this.authRepository) : super(LoginInitial()) {
    on<LoginSubmitted>((event, emit) async {
      emit(LoginLoading());
      final isValid = authRepository.validateCredentials(event.email, event.password);
      if (isValid) {
        await Future.delayed(Duration(seconds: 1));
        emit(LoginSuccess());
      } else {
        emit(LoginFailure("Invalid email or password format"));
      }
    });
  }
}

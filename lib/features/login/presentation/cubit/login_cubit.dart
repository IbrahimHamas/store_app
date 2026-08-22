import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/features/login/data/repo/auth_repository.dart';
import 'package:store_app/features/login/presentation/cubit/login_state.dart';

class LoginCubit extends Cubit<LoginStates> {
  final AuthRepository authRepository;

  LoginCubit(this.authRepository) : super(InitialState());

  Future<void> login({required String name, required String password}) async {
    emit(LoadingState());

    final result = await authRepository.login(
      username: name,
      password: password,
    );

    result.fold(
      (failure) => emit(FailureState(message: failure)),
      (_) => emit(SuccessState()),
    );
  }
}

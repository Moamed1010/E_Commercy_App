// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:e_commercy/features/login_screen/domain/entitiy/login_response_entity.dart';
import 'package:e_commercy/features/login_screen/domain/usecases/login_use_case.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase _loginUseCase;

  LoginCubit(this._loginUseCase) : super(LoginInitial());

  Future<void> login({
    required String userName,
    required String password,
  }) async {
    emit(LoginLoading());

    final result = await _loginUseCase.call(userName, password);

    result.fold(
      (failure) {
        emit(LoginFailure(failure.errMessage));
      },
      (success) {
        emit(LoginSuccess(success));
      },
    );
  }
}

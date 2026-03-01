import 'package:e_commercy/features/register_screen/domain/use_case/register_usr_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:e_commercy/features/register_screen/domain/entity/user_entity.dart';

import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUseCase registerUseCase;

  RegisterCubit(this.registerUseCase) : super(RegisterInitial());

  Future<void> register({
    required String email,
    required String password,
    required String username,
  }) async {
    emit(RegisterLoading());

    final userEntity = UserEntity(
      email: email,
      password: password,
      username: username,
    );

    final result = await registerUseCase.call(userEntity);

    result.fold(
      (failure) {
        emit(RegisterFailure(errMessage: failure.errMessage));
      },
      (success) {
        emit(RegisterSuccess());
      },
    );
  }
}

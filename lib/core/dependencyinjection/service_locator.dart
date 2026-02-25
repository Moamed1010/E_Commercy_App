import 'package:e_commercy/core/networking/dio_helper.dart';
import 'package:e_commercy/features/login_screen/data/data_scource/login_remote_data_source.dart';
import 'package:e_commercy/features/login_screen/data/repo/login_repo_imp.dart';
import 'package:e_commercy/features/login_screen/domain/repo/login_repo.dart';
import 'package:e_commercy/features/login_screen/domain/usecases/login_use_case.dart';
import 'package:e_commercy/features/login_screen/presentation/manager/login_cubit/login_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  // 1. Dio & Network
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => DioHelper(sl()));

  // 2. Data Sources
  sl.registerLazySingleton<LoginRemoteDataSource>(
    () => LoginRemoteDataSourceRepoImpl(sl()),
  );

  // 3. Repositories
  sl.registerLazySingleton<LoginRepo>(() => LoginRepoImp(sl()));

  sl.registerLazySingleton(() => LoginUseCase(sl()));

  sl.registerFactory(() => LoginCubit(sl()));
}

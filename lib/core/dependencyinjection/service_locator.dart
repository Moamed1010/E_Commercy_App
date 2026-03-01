import 'package:e_commercy/core/networking/dio_helper.dart';
import 'package:e_commercy/core/storage_helper/storage_helper.dart';
import 'package:e_commercy/features/home_screen/data/data_source/home_remot_data_source.dart';
import 'package:e_commercy/features/home_screen/data/repo/home_repo_impl.dart';
import 'package:e_commercy/features/home_screen/domain/repo/home_repo.dart';
import 'package:e_commercy/features/home_screen/domain/use_case/get_all_product_use_case.dart';
import 'package:e_commercy/features/home_screen/domain/use_case/get_categories_use_case.dart';
import 'package:e_commercy/features/home_screen/domain/use_case/get_product_category_use_case.dart';
import 'package:e_commercy/features/home_screen/presentation/manager/category/category_cubit.dart';
import 'package:e_commercy/features/home_screen/presentation/manager/product/product_cubit.dart';
import 'package:e_commercy/features/login_screen/data/data_scource/login_remote_data_source.dart';
import 'package:e_commercy/features/login_screen/data/repo/login_repo_imp.dart';
import 'package:e_commercy/features/login_screen/domain/repo/login_repo.dart';
import 'package:e_commercy/features/login_screen/domain/usecases/login_use_case.dart';
import 'package:e_commercy/features/login_screen/presentation/manager/login_cubit/login_cubit.dart';
import 'package:e_commercy/features/register_screen/data/remote_data_source/register_remote_data_source.dart';
import 'package:e_commercy/features/register_screen/data/repo/register_repo_impl.dart';
import 'package:e_commercy/features/register_screen/domain/repo/register_repo.dart';
import 'package:e_commercy/features/register_screen/domain/use_case/register_usr_case.dart';
import 'package:e_commercy/features/register_screen/persentation/manger/register_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => DioHelper(sl()));
  sl.registerLazySingleton(() => StorageHelper());

  sl.registerLazySingleton<LoginRemoteDataSource>(
    () => LoginRemoteDataSourceRepoImpl(sl(), sl()),
  );

  sl.registerLazySingleton<LoginRepo>(() => LoginRepoImp(sl()));

  sl.registerLazySingleton(() => LoginUseCase(sl()));

  sl.registerFactory(() => LoginCubit(sl()));

  /// ================= Register Feature (New) =================

  // 1. Data Source (بيحتاج DioHelper)
  sl.registerLazySingleton<RegisterRemoteDataSource>(
    () => RegisterRemoteDataSourceImp(sl()),
  );

  // 2. Repository (بيحتاج DataSource)
  sl.registerLazySingleton<RegisterRepo>(() => RegisterRepoImpl(sl()));

  // 3. Use Case (بيحتاج Repo)
  sl.registerLazySingleton(() => RegisterUseCase(sl()));

  // 4. Cubit (بيحتاج UseCase)
  // بنستخدم registerFactory عشان يعمل Instance جديد كل مرة نفتح الشاشة
  sl.registerFactory(() => RegisterCubit(sl()));

  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(sl()),
  );

  // 2. Repository
  sl.registerLazySingleton<HomeRepo>(() => HomeRepoImpl(sl()));

  // 3. Use Cases
  sl.registerLazySingleton(() => GetCategoriesUseCase(sl()));

  sl.registerLazySingleton(() => GetAllProductsUseCase(sl()));
  sl.registerLazySingleton(() => GetProductCategoryUseCase(sl()));

  // 4. Cubits
  // Category Cubit
  sl.registerFactory(() => CategoryCubit(sl()));

  // Product Cubit (بياخد 2 UseCases الآن)
  sl.registerFactory(() => ProductCubit(sl(), sl()));
}

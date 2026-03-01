// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:e_commercy/features/home_screen/domain/use_case/get_categories_use_case.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

part 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final GetCategoriesUseCase getCategoriesUseCase;

  CategoryCubit(this.getCategoriesUseCase) : super(CategoryInitial());

  Future<void> getCategories() async {
    emit(CategoryLoading());

    final result = await getCategoriesUseCase.call();

    result.fold(
      (failure) => emit(CategoryFailure(failure.errMessage)),
      (categories) => emit(CategorySuccess(categories)),
    );
  }
}

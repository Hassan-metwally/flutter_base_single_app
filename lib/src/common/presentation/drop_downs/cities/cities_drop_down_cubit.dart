import '../../../../../../core/core.dart';
import '../../../../../../core/di/di.dart';
import '../../../domain/entities/city_entity.dart';
import '../../../domain/usecases/get_cities_usecase.dart';
import '../drop_downs/drop_down_cubit.dart';

class CitiesDropDownCubit extends DropDownCubit<CityEntity> {
  CitiesDropDownCubit();

  final GetCitiesUseCase _getCitiesUseCase = injector();

  @override
  void fetch() async {
    if (state.isSuccess) return;
    emit(const Async.loading());
    final result = await _getCitiesUseCase(NoParams());
    result.fold(
      (failer) {
        emit(Async.failure(failer));
      },
      (data) {
        emit(Async.success(data));
      },
    );
  }
}

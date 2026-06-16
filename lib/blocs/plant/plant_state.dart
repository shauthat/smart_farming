part of 'plant_bloc.dart';

@freezed
class PlantState with _$PlantState {
  const factory PlantState.initial() = _Initial;
  const factory PlantState.loading() = _Loading;
  const factory PlantState.loaded({required Plant plant}) = _Loaded;
  const factory PlantState.error({required AppException error}) = _Error;
}

part of 'soil_moisture_bloc.dart';

@freezed
class SoilMoistureState with _$SoilMoistureState {
  const factory SoilMoistureState.initial() = _Initial;
  const factory SoilMoistureState.loading() = _Loading;
  const factory SoilMoistureState.loaded({
    required int plantId,
    required List<SoilMoisture> soilMoistures,
    required int page,
    required bool hasReachedMax,
  }) = _Loaded;
  const factory SoilMoistureState.error({required AppException error}) = _Error;
}

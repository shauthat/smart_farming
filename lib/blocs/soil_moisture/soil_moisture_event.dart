part of 'soil_moisture_bloc.dart';

@freezed
class SoilMoistureEvent with _$SoilMoistureEvent {
  const factory SoilMoistureEvent.viewSoilMoistureList(
      {required int plantId, int? page}) = _ViewSoilMoistureList;

  const factory SoilMoistureEvent.viewPlant({required int plantId}) =
      _ViewPlant;

  const factory SoilMoistureEvent.viewPlantLoaded({
    required int plantId,
    required List<SoilMoisture> soilMoistures,
    int? page,
  }) = _ViewPlantLoaded;
}

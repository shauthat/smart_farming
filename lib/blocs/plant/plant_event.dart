part of 'plant_bloc.dart';

@freezed
class PlantEvent with _$PlantEvent {
  const factory PlantEvent.viewPlant({required int plantId}) = _ViewPlant;
}

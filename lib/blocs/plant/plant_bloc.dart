import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:smart_farming/data/models/app_exception.dart';
import 'package:smart_farming/data/models/plant.dart';
import 'package:smart_farming/data/repositories/plant_repository.dart';
import 'package:smart_farming/utils/bloc_event_transformers.dart';

part 'plant_event.dart';
part 'plant_state.dart';
part 'plant_bloc.freezed.dart';

class PlantBloc extends Bloc<PlantEvent, PlantState> {
  final PlantRepository _repository = const PlantRepository();
  final _storage = const FlutterSecureStorage();

  PlantBloc() : super(const _Initial()) {
    on<PlantEvent>((event, emit) async {
      await event.when(
        viewPlant: (plantId) async {
          try {
            emit(const PlantState.loading());

            String? token = await _storage.read(key: 'token');
            final plant = await _repository.getItem(token, plantId);

            emit(PlantState.loaded(plant: plant));
          } on DioException catch (e) {
            emit(PlantState.error(
              error: AppException.fromDioException(e),
            ));
          } catch (e) {
            if (kDebugMode) {
              print('PlantState.error : ${e.toString()}');
            }
            emit(PlantState.error(
                error: AppException(
                    message: 'An unexpected error occurred: ${e.toString()}')));
          }
        },
      );
    }, transformer: throttleDroppable(const Duration(seconds: 1)));
  }
}

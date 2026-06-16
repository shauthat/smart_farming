import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:smart_farming/data/models/app_exception.dart';
import 'package:smart_farming/data/models/soil_moisture.dart';
import 'package:smart_farming/data/repositories/soil_moisture_repository.dart';
import 'package:smart_farming/utils/bloc_event_transformers.dart';

part 'soil_moisture_event.dart';
part 'soil_moisture_state.dart';
part 'soil_moisture_bloc.freezed.dart';

class SoilMoistureBloc extends Bloc<SoilMoistureEvent, SoilMoistureState> {
  final SoilMoistureRepository _repository = const SoilMoistureRepository();
  final _storage = const FlutterSecureStorage();

  SoilMoistureBloc() : super(const _Initial()) {
    on<_ViewSoilMoistureList>((event, emit) async {
      int plantId = event.plantId;
      int? page = event.page;

      if (state is _Initial || state is _Error || page != null) {
        try {
          emit(const SoilMoistureState.loading());

          String? token = await _storage.read(key: 'token');
          final soilMoistures =
              await _repository.getList(token, plantId, page ?? 1);

          emit(SoilMoistureState.loaded(
              plantId: plantId,
              soilMoistures: soilMoistures,
              page: page ?? 1,
              hasReachedMax: soilMoistures.length < 15 ? true : false));
        } on DioException catch (e) {
          emit(SoilMoistureState.error(
            error: AppException.fromDioException(e),
          ));
        } catch (e) {
          if (kDebugMode) {
            print('SoilMoistureState.error : ${e.toString()}');
          }
          emit(SoilMoistureState.error(
              error: AppException(
                  message: 'An unexpected error occurred: ${e.toString()}')));
        }
      } else {
        try {
          String? token = await _storage.read(key: 'token');
          _Loaded soilMoisturesLoaded = state as _Loaded;

          final soilMoistures = await _repository.getList(
              token, plantId, soilMoisturesLoaded.page + 1);

          emit((soilMoistures.isEmpty)
              ? soilMoisturesLoaded.copyWith(hasReachedMax: true)
              : SoilMoistureState.loaded(
                  plantId: plantId,
                  soilMoistures:
                      soilMoisturesLoaded.soilMoistures + soilMoistures,
                  page: soilMoisturesLoaded.page + 1,
                  hasReachedMax: false));
        } catch (e) {
          if (kDebugMode) {
            print('SoilMoistureState.error : ${e.toString()}');
          }
        }
      }
    }, transformer: throttleDroppable(const Duration(seconds: 1)));

    // Ketika terjadi Event viewPlant pada PlantBloc
    on<SoilMoistureEvent>((event, emit) {
      event.whenOrNull(
        viewPlant: (plantId) {
          emit(const SoilMoistureState.loading());
        },
        viewPlantLoaded: (plantId, soilMoistures, page) {
          emit(SoilMoistureState.loaded(
            plantId: plantId,
            soilMoistures: soilMoistures,
            page: page ?? 1,
            hasReachedMax: soilMoistures.length < 15 ? true : false,
          ));
        },
      );
    });
  }
}

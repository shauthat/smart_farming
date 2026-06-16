import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:smart_farming/data/models/app_exception.dart';
import 'package:smart_farming/data/models/dashboard.dart';
import 'package:smart_farming/data/repositories/dashboard_repository.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';
part 'dashboard_bloc.freezed.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final DashboardRepository _repository = const DashboardRepository();
  final _storage = const FlutterSecureStorage();

  DashboardBloc() : super(const _Initial()) {
    on<DashboardEvent>((event, emit) async {
      await event.when(
        viewDashboard: () async {
          try {
            emit(const DashboardState.loading());
            String? token = await _storage.read(key: 'token');

            final dashboard = await _repository.getData(token);

            emit(DashboardState.loaded(dashboard: dashboard));
          } on DioException catch (e) {
            final appException = AppException.fromDioException(e);
            if (appException.statusCode == 401) {
              await _storage.deleteAll();
            }

            emit(DashboardState.error(
              error: appException,
            ));
          } catch (e) {
            if (kDebugMode) {
              print('DashboardState.error : ${e.toString()}');
            }
            emit(DashboardState.error(
                error: AppException(
                    message: 'An unexpected error occurred: ${e.toString()}')));
          }
        },
      );
    });
  }
}

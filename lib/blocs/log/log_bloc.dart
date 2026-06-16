import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:smart_farming/data/models/app_exception.dart';
import 'package:smart_farming/data/models/log.dart';
import 'package:smart_farming/data/repositories/log_repository.dart';
import 'package:smart_farming/utils/bloc_event_transformers.dart';

part 'log_event.dart';
part 'log_state.dart';
part 'log_bloc.freezed.dart';

class LogBloc extends Bloc<LogEvent, LogState> {
  final LogRepository _repository = const LogRepository();
  final _storage = const FlutterSecureStorage();

  LogBloc() : super(const _Initial()) {
    on<LogEvent>((event, emit) async {
      await event.when(
        viewLogList: (page) async {
          if (state is _Initial || state is _Error || page != null) {
            try {
              emit(const LogState.loading());

              String? token = await _storage.read(key: 'token');
              final logs = await _repository.getList(token, page ?? 1);

              emit(LogState.loaded(
                  logs: logs,
                  page: page ?? 1,
                  hasReachedMax: logs.length < 15 ? true : false));
            } on DioException catch (e) {
              emit(LogState.error(
                error: AppException.fromDioException(e),
              ));
            } catch (e) {
              if (kDebugMode) {
                print('LogState.error : ${e.toString()}');
              }
              emit(LogState.error(
                  error: AppException(
                      message:
                          'An unexpected error occurred: ${e.toString()}')));
            }
          } else {
            try {
              String? token = await _storage.read(key: 'token');
              _Loaded logsLoaded = state as _Loaded;

              final logs =
                  await _repository.getList(token, logsLoaded.page + 1);
              emit((logs.isEmpty)
                  ? logsLoaded.copyWith(hasReachedMax: true)
                  : LogState.loaded(
                      logs: logsLoaded.logs + logs,
                      page: logsLoaded.page + 1,
                      hasReachedMax: false));
            } catch (e) {
              if (kDebugMode) {
                print('LogState.error [Infinite List] : ${e.toString()}');
              }
            }
          }
        },
      );
    }, transformer: throttleDroppable(const Duration(seconds: 1)));
  }
}

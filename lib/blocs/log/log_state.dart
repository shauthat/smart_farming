part of 'log_bloc.dart';

@freezed
class LogState with _$LogState {
  const factory LogState.initial() = _Initial;
  const factory LogState.loading() = _Loading;
  const factory LogState.loaded({
    required List<Log> logs,
    required int page,
    required bool hasReachedMax ,
  }) = _Loaded;
  const factory LogState.error({required AppException error}) = _Error;
}

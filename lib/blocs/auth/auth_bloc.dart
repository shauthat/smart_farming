import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:smart_farming/data/models/app_exception.dart';
import 'package:smart_farming/data/models/user.dart';
import 'package:smart_farming/data/repositories/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _repository = const AuthRepository();
  final _storage = const FlutterSecureStorage();

  AuthBloc() : super(const _Initial()) {
    on<AuthEvent>((event, emit) async {
      await event.when(
        login: (email, password) async {
          try {
            emit(const AuthState.loading());

            final user = await _repository.login(email, password);

            emit(AuthState.authenticated(user: user));
          } on DioException catch (e) {
            emit(AuthState.error(
              error: AppException.fromDioException(e),
            ));
          } catch (e) {
            if (kDebugMode) {
              print('AuthState.error : ${e.toString()}');
            }
            emit(AuthState.error(
                error: AppException(
                    message: 'An unexpected error occurred: ${e.toString()}')));
          }
        },
        logout: () async {
          try {
            emit(const AuthState.loading());

            String? token = await _storage.read(key: 'token');
            await _repository.logout(token);

            await _storage.deleteAll();

            emit(const AuthState.loggedOut());
          } on DioException catch (e) {
            emit(AuthState.error(
              error: AppException.fromDioException(e),
            ));
          } catch (e) {
            if (kDebugMode) {
              print('AuthState.error : ${e.toString()}');
            }
            emit(AuthState.error(
                error: AppException(
                    message: 'An unexpected error occurred: ${e.toString()}')));
          }
        },
      );
    });
  }
}

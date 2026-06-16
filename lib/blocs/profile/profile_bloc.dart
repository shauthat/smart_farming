import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:smart_farming/data/models/app_exception.dart';
import 'package:smart_farming/data/models/user.dart';
import 'package:smart_farming/data/repositories/user_repository.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final UserRepository _repository = const UserRepository();
  final _storage = const FlutterSecureStorage();

  ProfileBloc() : super(const _Initial()) {
    on<ProfileEvent>((event, emit) async {
      await event.when(
        viewProfile: () async {
          try {
            emit(const ProfileState.loading());
            String? token = await _storage.read(key: 'token');

            final user = await _repository.getItem(token);

            emit(ProfileState.loaded(user: user));
          } on DioException catch (e) {
            final appException = AppException.fromDioException(e);
            if (appException.statusCode == 401) {
              await _storage.deleteAll();
            }

            emit(ProfileState.error(
              error: appException,
            ));
          } catch (e) {
            if (kDebugMode) {
              print('ProfileState.error : ${e.toString()}');
            }
            emit(ProfileState.error(
                error: AppException(
                    message: 'An unexpected error occurred: ${e.toString()}')));
          }
        },
      );
    });
  }
}

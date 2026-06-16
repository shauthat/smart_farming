import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:smart_farming/constants.dart';
import 'package:smart_farming/data/models/user.dart';
import 'package:smart_farming/data/services/api_service.dart';
import 'package:smart_farming/utils/platforms.dart';

class AuthRepository {
  final ApiService apiService;
  final _storage = const FlutterSecureStorage();

  const AuthRepository({
    this.apiService = const ApiService(),
  });

  Future<User> login(String email, String password) async {
    String url = '$kApiUrl/login';
    String? token;
    String deviceName = getPlatformName();

    final data = {
      'email': email,
      'password': password,
      'device_name': deviceName,
    };

    final response = await apiService.post(url, token, data: data);

    final user = User.fromJson(response['data']);

    await _storage.write(key: 'token', value: response['data']['token']);

    return user;
  }

  Future<void> logout(String? token) async {
    String url = '$kApiUrl/logout';

    await apiService.post(url, token);
  }
}

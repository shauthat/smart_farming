import 'package:smart_farming/constants.dart';
import 'package:smart_farming/data/models/user.dart';
import 'package:smart_farming/data/services/api_service.dart';

class UserRepository {
  final ApiService apiService;

  const UserRepository({
    this.apiService = const ApiService(),
  });

  Future<User> getItem(String? token) async {
    String url = '$kApiUrl/profile';

    final response = await apiService.get(url, token);

    final user = User.fromJson(response['data']);
    return user;
  }
}

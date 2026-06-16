import 'package:smart_farming/constants.dart';
import 'package:smart_farming/data/models/log.dart';
import 'package:smart_farming/data/services/api_service.dart';

class LogRepository {
  final ApiService apiService;

  const LogRepository({
    this.apiService = const ApiService(),
  });

  Future<List<Log>> getList(String? token, int page) async {
    String url = '$kApiUrl/logs?page=$page';

    final response = await apiService.get(url, token);
    final data = response['data']['data'] as List<dynamic>;

    final logs = data.map((log) => Log.fromJson(log)).toList();
    return logs;
  }
}

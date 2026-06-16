import 'package:smart_farming/constants.dart';
import 'package:smart_farming/data/models/dashboard.dart';
import 'package:smart_farming/data/services/api_service.dart';

class DashboardRepository {
  final ApiService apiService;

  const DashboardRepository({
    this.apiService = const ApiService(),
  });

  Future<Dashboard> getData(String? token) async {
    String url = '$kApiUrl/dashboard';

    final response = await apiService.get(url, token);

    final dashboard = Dashboard.fromJson(response['data']);

    return dashboard;
  }
}

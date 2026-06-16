import 'package:smart_farming/constants.dart';
import 'package:smart_farming/data/models/soil_moisture.dart';
import 'package:smart_farming/data/services/api_service.dart';

class SoilMoistureRepository {
  final ApiService apiService;

  const SoilMoistureRepository({
    this.apiService = const ApiService(),
  });

  Future<List<SoilMoisture>> getList(
      String? token, int plantId, int page) async {
    String url = '$kApiUrl/plants/$plantId/soil-moistures?page=$page';

    final response = await apiService.get(url, token);
    final data = response['data']['data'] as List<dynamic>;

    final soilMoistures = data
        .map((soilMoisture) => SoilMoisture.fromJson(soilMoisture))
        .toList();

    return soilMoistures;
  }
}

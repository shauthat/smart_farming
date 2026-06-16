import 'package:smart_farming/constants.dart';
import 'package:smart_farming/data/models/plant.dart';
import 'package:smart_farming/data/services/api_service.dart';

class PlantRepository {
  final ApiService apiService;

  const PlantRepository({
    this.apiService = const ApiService(),
  });

  Future<Plant> getItem(String? token, int entityId) async {
    String url = '$kApiUrl/plants/$entityId';

    final response = await apiService.get(url, token);

    final plant = Plant.fromJson(response['data']);

    return plant;
  }
}

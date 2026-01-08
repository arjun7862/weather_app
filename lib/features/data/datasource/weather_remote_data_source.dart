import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../../../../core/network/api_client.dart';
import '../models/weather_model.dart';

class WeatherRemoteDataSource {
  final ApiClient apiClient;

  WeatherRemoteDataSource(this.apiClient);

  Future<WeatherModel> getWeather(
      double lat,
      double lon,
      ) async {

    final apiKey = dotenv.env['WEATHER_API_KEY'];

    if (apiKey == null || apiKey.isEmpty) {
      throw Exception('API key not found');
    }

    final data = await apiClient.get(
      'https://api.openweathermap.org/data/2.5/weather'
          '?lat=$lat&lon=$lon&units=metric&appid=$apiKey',
    );

    return WeatherModel.fromJson(data);
  }
}

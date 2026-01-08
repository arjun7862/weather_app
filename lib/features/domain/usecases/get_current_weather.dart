import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/weather_entity.dart';
import '../repository/weather_repository.dart';

class GetCurrentWeather {
  final WeatherRepository repository;

  GetCurrentWeather(this.repository);


  Future<Either<Failure, WeatherEntity>> call(
      double lat,
      double lon,
      ) {
    return repository.getCurrentWeather(lat, lon);
  }
}

import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/weather_entity.dart';
import '../../domain/repository/weather_repository.dart';
import '../datasource/weather_remote_data_source.dart';
import '../models/weather_model.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remote;

  WeatherRepositoryImpl(this.remote);

  @override
  Future<Either<Failure, WeatherEntity>> getCurrentWeather(
      double lat,
      double lon,
      ) async {
    try {
      final model = await remote.getWeather(lat, lon);
      return Right(model.toEntity());
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}

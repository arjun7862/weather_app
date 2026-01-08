import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../core/location/location_service.dart';
import '../core/network/api_client.dart';
import '../features/data/datasource/weather_remote_data_source.dart';
import '../features/data/repository/weather_repository_impl.dart';
import '../features/domain/repository/weather_repository.dart';
import '../features/domain/usecases/get_current_weather.dart';
import '../features/presentation/bloc/weather_bloc.dart';


final sl = GetIt.instance;

void init() {
  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton<ApiClient>(() => ApiClient(sl()));
  sl.registerLazySingleton<LocationService>(
        () => LocationServiceImpl(),
  );
  sl.registerLazySingleton<WeatherRemoteDataSource>(
        () => WeatherRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<WeatherRepository>(
        () => WeatherRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<GetCurrentWeather>(
        () => GetCurrentWeather(sl()),
  );

  sl.registerFactory<WeatherBloc>(
        () => WeatherBloc(sl()),
  );
}

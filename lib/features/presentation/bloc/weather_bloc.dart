import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_current_weather.dart';
import 'event/weather_event.dart';
import 'state/weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetCurrentWeather getCurrentWeather;

  WeatherBloc(this.getCurrentWeather)
      : super(const WeatherState.initial()) {
    on<FetchWeather>(_onFetchWeather);
  }


  Future<void> _onFetchWeather(
      FetchWeather event,
      Emitter<WeatherState> emit,
      ) async {
    emit(const WeatherState.loading());

    final result = await getCurrentWeather(
      event.lat,
      event.lon,
    );

    result.fold(
          (_) => emit(
        const WeatherState.error('Failed to load weather'),
      ),
          (weather) => emit(
        WeatherState.loaded(weather),
      ),
    );
  }
}

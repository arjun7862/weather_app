import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../domain/entities/weather_entity.dart';

part 'weather_state.freezed.dart';

@freezed
class WeatherState with _$WeatherState {
  const factory WeatherState.initial() = Initial;
  const factory WeatherState.loading() = Loading;
  const factory WeatherState.loaded(WeatherEntity weather) = Loaded;
  const factory WeatherState.error(String message) = Error;
}

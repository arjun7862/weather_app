import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather_event.freezed.dart';

@freezed
class WeatherEvent with _$WeatherEvent {
  const factory WeatherEvent.fetch(
      double lat,
      double lon,
      ) = FetchWeather;

  @override
  // TODO: implement lat
  double get lat => throw UnimplementedError();

  @override
  // TODO: implement lon
  double get lon => throw UnimplementedError();
}

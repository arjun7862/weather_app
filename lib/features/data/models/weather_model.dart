import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/weather_entity.dart';

part 'weather_model.freezed.dart';

@freezed
class WeatherModel with _$WeatherModel {
  const factory WeatherModel({
    required double temperature,
    required String description,
  }) = _WeatherModel;

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      temperature: (json['main']['temp'] as num).toDouble(),
      description: json['weather'][0]['description'],
    );
  }

  @override
  // TODO: implement description
  String get description => throw UnimplementedError();

  @override
  // TODO: implement temperature
  double get temperature => throw UnimplementedError();

}

extension WeatherModelMapper on WeatherModel {
  WeatherEntity toEntity() {
    return WeatherEntity(
      temperature: temperature,
      description: description,
    );
  }
}

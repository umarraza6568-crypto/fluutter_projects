import '../Model/location_model.dart';
import '../Model/cuurrent_weather_model.dart';
import '../Model/fore_cast_day.dart';

class WeatherResponseModel {
  final LocationModel location;
  final CurrentWeatherModel current;
  final List<ForecastDayModel> forecast;

  WeatherResponseModel({
    required this.location,
    required this.current,
    required this.forecast,
  });

  factory WeatherResponseModel.fromJson(Map<String, dynamic> json) {
    final forecastJson = json['forecast']?['forecastday'] as List?;

    return WeatherResponseModel(
      location: LocationModel.fromJson(json['location'] ?? {}),

      current: CurrentWeatherModel.fromJson(json['current'] ?? {}),

      forecast:
          forecastJson
              ?.map((e) => ForecastDayModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

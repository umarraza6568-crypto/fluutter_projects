import '../Model/day_forecast_nodel.dart';
import '../Model/AstroModel.dart';
import '../Model/hour_forecast_model.dart';

class ForecastDayModel {
  final String date;
  final int dateEpoch;
  final DayForecastModel day;
  final AstroModel astro;
  final List<HourForecastModel> hour;

  ForecastDayModel({
    required this.date,
    required this.dateEpoch,
    required this.day,
    required this.astro,
    required this.hour,
  });

  factory ForecastDayModel.fromJson(Map<String, dynamic> json) {
    return ForecastDayModel(
      date: json['date'] ?? '',
      dateEpoch: json['date_epoch'] ?? 0,
      day: DayForecastModel.fromJson(json['day'] ?? {}),
      astro: AstroModel.fromJson(json['astro'] ?? {}),
      hour: (json['hour'] as List<dynamic>?)
              ?.map((e) => HourForecastModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
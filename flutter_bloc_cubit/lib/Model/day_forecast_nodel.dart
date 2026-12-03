import '../Model/condition_model.dart';

class DayForecastModel {
  final double maxtempC;
  final double maxtempF;
  final double mintempC;
  final double mintempF;
  final double avgtempC;
  final double avgtempF;
  final double maxwindMph;
  final double maxwindKph;
  final double totalprecipMm;
  final double totalprecipIn;
  final double totalsnowCm;
  final double avgvisKm;
  final double avgvisMiles;
  final int avghumidity;
  final int dailyWillItRain;
  final int dailyChanceOfRain;
  final int dailyWillItSnow;
  final int dailyChanceOfSnow;
  final ConditionModel condition;
  final double uv;
  final double avgwetbulbC;
  final double avgwetbulbF;
  final double maxwetbulbC;
  final double maxwetbulbF;

  DayForecastModel({
    required this.maxtempC,
    required this.maxtempF,
    required this.mintempC,
    required this.mintempF,
    required this.avgtempC,
    required this.avgtempF,
    required this.maxwindMph,
    required this.maxwindKph,
    required this.totalprecipMm,
    required this.totalprecipIn,
    required this.totalsnowCm,
    required this.avgvisKm,
    required this.avgvisMiles,
    required this.avghumidity,
    required this.dailyWillItRain,
    required this.dailyChanceOfRain,
    required this.dailyWillItSnow,
    required this.dailyChanceOfSnow,
    required this.condition,
    required this.uv,
    required this.avgwetbulbC,
    required this.avgwetbulbF,
    required this.maxwetbulbC,
    required this.maxwetbulbF,
  });

  factory DayForecastModel.fromJson(Map<String, dynamic> json) {
    return DayForecastModel(
      maxtempC: (json['maxtemp_c'] as num?)?.toDouble() ?? 0.0,
      maxtempF: (json['maxtemp_f'] as num?)?.toDouble() ?? 0.0,
      mintempC: (json['mintemp_c'] as num?)?.toDouble() ?? 0.0,
      mintempF: (json['mintemp_f'] as num?)?.toDouble() ?? 0.0,
      avgtempC: (json['avgtemp_c'] as num?)?.toDouble() ?? 0.0,
      avgtempF: (json['avgtemp_f'] as num?)?.toDouble() ?? 0.0,
      maxwindMph: (json['maxwind_mph'] as num?)?.toDouble() ?? 0.0,
      maxwindKph: (json['maxwind_kph'] as num?)?.toDouble() ?? 0.0,
      totalprecipMm: (json['totalprecip_mm'] as num?)?.toDouble() ?? 0.0,
      totalprecipIn: (json['totalprecip_in'] as num?)?.toDouble() ?? 0.0,
      totalsnowCm: (json['totalsnow_cm'] as num?)?.toDouble() ?? 0.0,
      avgvisKm: (json['avgvis_km'] as num?)?.toDouble() ?? 0.0,
      avgvisMiles: (json['avgvis_miles'] as num?)?.toDouble() ?? 0.0,
      avghumidity: json['avghumidity'] ?? 0,
      dailyWillItRain: json['daily_will_it_rain'] ?? 0,
      dailyChanceOfRain: json['daily_chance_of_rain'] ?? 0,
      dailyWillItSnow: json['daily_will_it_snow'] ?? 0,
      dailyChanceOfSnow: json['daily_chance_of_snow'] ?? 0,
      condition: ConditionModel.fromJson(json['condition'] ?? {}),
      uv: (json['uv'] as num?)?.toDouble() ?? 0.0,
      avgwetbulbC: (json['avgwetbulb_c'] as num?)?.toDouble() ?? 0.0,
      avgwetbulbF: (json['avgwetbulb_f'] as num?)?.toDouble() ?? 0.0,
      maxwetbulbC: (json['maxwetbulb_c'] as num?)?.toDouble() ?? 0.0,
      maxwetbulbF: (json['maxwetbulb_f'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

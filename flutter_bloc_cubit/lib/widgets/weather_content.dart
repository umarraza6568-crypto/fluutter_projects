import 'package:flutter/material.dart';

import '../Model/weather_respond_model.dart';
import '../Responsive/responsive.dart';
import 'weathe_info_card.dart';
import 'forecast_card.dart';
import 'hourly_forecast.dart';

class WeatherContent extends StatelessWidget {
  final WeatherResponseModel weather;

  const WeatherContent({
    super.key,
    required this.weather,
  });

  // Get next 24 hours
  List<dynamic> getNext24Hours() {
    final hours = <dynamic>[];

    for (final day in weather.forecast) {
      hours.addAll(day.hour);
    }

    return hours.take(24).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: Responsive.maxContentWidth(context),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: Responsive.horizontalPadding(context),
            right: Responsive.horizontalPadding(context),
            bottom: 30,
          ),
          child: Column(
            children: [

              // ================= LOCATION =================

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.location_on,
                    color: Colors.white,
                    size: Responsive.value(
                      context: context,
                      mobile: 22,
                      tablet: 26,
                      desktop: 30,
                    ),
                  ),

                  const SizedBox(width: 5),

                  Flexible(
                    child: Text(
                      weather.location.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: Responsive.value(
                          context: context,
                          mobile: 22,
                          tablet: 27,
                          desktop: 32,
                        ),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: Responsive.value(
                  context: context,
                  mobile: 20,
                  tablet: 25,
                  desktop: 30,
                ),
              ),

              // ================= WEATHER ICON =================

              Icon(
                Icons.wb_sunny_rounded,
                color: Colors.amber,
                size: Responsive.value(
                  context: context,
                  mobile: 75,
                  tablet: 100,
                  desktop: 120,
                ),
              ),

              const SizedBox(height: 10),

              // ================= TEMPERATURE =================

              Text(
                '${weather.current.tempC.round()}°',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: Responsive.value(
                    context: context,
                    mobile: 64,
                    tablet: 82,
                    desktop: 100,
                  ),
                  fontWeight: FontWeight.w300,
                  height: 1,
                ),
              ),

              const SizedBox(height: 10),

              // ================= CONDITION =================

              Text(
                weather.current.condition.text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: Responsive.value(
                    context: context,
                    mobile: 18,
                    tablet: 22,
                    desktop: 26,
                  ),
                ),
              ),

              const SizedBox(height: 6),

              // ================= FEELS LIKE =================

              Text(
                'Feels like '
                '${weather.current.feelslikeC.round()}°',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: Responsive.value(
                    context: context,
                    mobile: 14,
                    tablet: 16,
                    desktop: 18,
                  ),
                ),
              ),

              SizedBox(
                height: Responsive.value(
                  context: context,
                  mobile: 25,
                  tablet: 30,
                  desktop: 35,
                ),
              ),

              // ================= WEATHER DETAILS =================

              Row(
                children: [
                  WeatherInfoCard(
                    icon: Icons.water_drop,
                    title: 'Humidity',
                    value:
                        '${weather.current.humidity}%',
                  ),

                  SizedBox(
                    width: Responsive.value(
                      context: context,
                      mobile: 10,
                      tablet: 15,
                      desktop: 20,
                    ),
                  ),

                  WeatherInfoCard(
                    icon: Icons.air,
                    title: 'Wind',
                    value:
                        '${weather.current.windKph} km/h',
                  ),
                ],
              ),

              SizedBox(
                height: Responsive.value(
                  context: context,
                  mobile: 25,
                  tablet: 30,
                  desktop: 35,
                ),
              ),

              // ================= HOURLY FORECAST =================

              HourlyForecast(
                hours: getNext24Hours(),
              ),

              SizedBox(
                height: Responsive.value(
                  context: context,
                  mobile: 25,
                  tablet: 30,
                  desktop: 35,
                ),
              ),

              // ================= 7 DAY FORECAST =================

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '7-Day Forecast',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: Responsive.value(
                      context: context,
                      mobile: 19,
                      tablet: 23,
                      desktop: 27,
                    ),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                height: Responsive.value(
                  context: context,
                  mobile: 170,
                  tablet: 190,
                  desktop: 210,
                ),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: weather.forecast.length,
                  itemBuilder: (context, index) {
                    return ForecastCard(
                      forecast: weather.forecast[index],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
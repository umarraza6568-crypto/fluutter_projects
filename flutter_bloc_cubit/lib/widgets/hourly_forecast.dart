import 'package:flutter/material.dart';

import '../Responsive/responsive.dart';


class HourlyForecast extends StatelessWidget {
  final List<dynamic> hours;

  const HourlyForecast({super.key, required this.hours});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hourly Forecast',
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

        const SizedBox(height: 12),

        SizedBox(
          height: Responsive.value(
            context: context,
            mobile: 145,
            tablet: 160,
            desktop: 175,
          ),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: hours.length,
            itemBuilder: (context, index) {
              final hour = hours[index];

              return Container(
                width: Responsive.value(
                  context: context,
                  mobile: 85,
                  tablet: 100,
                  desktop: 115,
                ),
                margin: EdgeInsets.only(
                  right: Responsive.value(
                    context: context,
                    mobile: 10,
                    tablet: 14,
                    desktop: 18,
                  ),
                ),
                padding: const EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(18),
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _getTime(hour.time),
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: Responsive.value(
                          context: context,
                          mobile: 13,
                          tablet: 15,
                          desktop: 17,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Icon(
                      Icons.wb_sunny_rounded,
                      color: Colors.amber,
                      size: 32,
                    ),

                    const SizedBox(height: 8),

                    Text(
                      '${hour.tempC.round()}°',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: Responsive.value(
                          context: context,
                          mobile: 19,
                          tablet: 22,
                          desktop: 25,
                        ),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  String _getTime(String time) {
    final dateTime = DateTime.parse(time);

    int hour = dateTime.hour;

    final period = hour >= 12 ? 'PM' : 'AM';

    hour = hour % 12;

    if (hour == 0) {
      hour = 12;
    }

    return '$hour $period';
  }
}

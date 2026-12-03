import 'package:flutter/material.dart';

import '../Responsive/responsive.dart';

class ForecastCard extends StatelessWidget {
  final dynamic forecast;

  const ForecastCard({
    super.key,
    required this.forecast,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Responsive.value(
        context: context,
        mobile: 120,
        tablet: 145,
        desktop: 165,
      ),

      margin: EdgeInsets.only(
        right: Responsive.value(
          context: context,
          mobile: 10,
          tablet: 14,
          desktop: 18,
        ),
      ),

      padding: EdgeInsets.all(
        Responsive.value(
          context: context,
          mobile: 12,
          tablet: 16,
          desktop: 18,
        ),
      ),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.15),
        ),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Date
          Text(
            forecast.date,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white,
              fontSize: Responsive.value(
                context: context,
                mobile: 13,
                tablet: 15,
                desktop: 17,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Weather icon
          Icon(
            Icons.wb_sunny_rounded,
            color: Colors.amber,
            size: Responsive.value(
              context: context,
              mobile: 35,
              tablet: 42,
              desktop: 48,
            ),
          ),

          const SizedBox(height: 10),

          // Maximum temperature
          Text(
            '${forecast.day.maxtempC.round()}°',
            style: TextStyle(
              color: Colors.white,
              fontSize: Responsive.value(
                context: context,
                mobile: 21,
                tablet: 24,
                desktop: 27,
              ),
              fontWeight: FontWeight.bold,
            ),
          ),

          // Minimum temperature
          Text(
            '${forecast.day.mintempC.round()}°',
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
        ],
      ),
    );
  }
}
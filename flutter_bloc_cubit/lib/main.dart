import 'package:flutter/material.dart';
import 'package:flutter_bloc_cubit/Theme/light_theme.dart';
import 'package:flutter_bloc_cubit/Theme/theme_dark.dart';
import 'package:flutter_bloc_cubit/view/weather_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.system,
      home: const WeatherScreen(),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../Cubit/weather_cubit.dart';
import '../Cubit/weather_state.dart';
import '../Services/weather_api_services.dart';
import '../Responsive/responsive.dart';
import '../widgets/weather_content.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => WeatherCubit(WeatherApiServices()),
      child: const WeatherView(),
    );
  }
}

class WeatherView extends StatefulWidget {
  const WeatherView({super.key});

  @override
  State<WeatherView> createState() => _WeatherViewState();
}

class _WeatherViewState extends State<WeatherView> {
  final TextEditingController cityController = TextEditingController(
    text: 'Lahore',
  );

  @override
  void initState() {
    super.initState();

    context.read<WeatherCubit>().getWeather('Lahore');
  }

  @override
  void dispose() {
    cityController.dispose();
    super.dispose();
  }

  void searchWeather() {
    final city = cityController.text.trim();

    if (city.isNotEmpty) {
      context.read<WeatherCubit>().getWeather(city);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Weather App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1976D2), Color(0xFF42A5F5), Color(0xFF90CAF9)],
          ),
        ),

        child: SafeArea(
          child: Column(
            children: [
              // ================= SEARCH BAR =================
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.horizontalPadding(context),
                  vertical: 12,
                ),

                child: TextField(
                  controller: cityController,

                  style: const TextStyle(color: Colors.white),

                  decoration: InputDecoration(
                    hintText: 'Enter city',

                    hintStyle: const TextStyle(color: Colors.white70),

                    prefixIcon: const Icon(
                      Icons.location_city,
                      color: Colors.white,
                    ),

                    suffixIcon: IconButton(
                      onPressed: searchWeather,
                      icon: const Icon(Icons.search, color: Colors.white),
                    ),

                    filled: true,

                    fillColor: Colors.white.withOpacity(0.15),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                  ),

                  onSubmitted: (_) {
                    searchWeather();
                  },
                ),
              ),

              // ================= WEATHER CONTENT =================
              Expanded(
                child: BlocBuilder<WeatherCubit, WeatherState>(
                  builder: (context, state) {
                    if (state is WeatherInitial) {
                      return const Center(
                        child: Text(
                          'Search for a city',
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      );
                    }

                    if (state is WeatherLoading) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }

                    if (state is WeatherLoaded) {
                      return WeatherContent(weather: state.weather);
                    }

                    if (state is WeatherError) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.error_outline,
                                color: Colors.white,
                                size: 60,
                              ),

                              const SizedBox(height: 15),

                              Text(
                                state.message,
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.white),
                              ),

                              const SizedBox(height: 20),

                              ElevatedButton.icon(
                                onPressed: searchWeather,
                                icon: const Icon(Icons.refresh),
                                label: const Text('Try Again'),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return const SizedBox();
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

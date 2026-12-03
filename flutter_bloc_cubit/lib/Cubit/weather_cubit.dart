import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_cubit/Services/weather_api_services.dart';
import 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  final WeatherApiServices weatherApiServices;

  WeatherCubit(this.weatherApiServices) : super(WeatherInitial());

  Future<void> getWeather(String city) async {
    emit(WeatherLoading());

    try {
      final weather = await weatherApiServices.getWeather(city);

      emit(WeatherLoaded(weather));
    } catch (e) {
      emit(WeatherError(e.toString()));
    }
  }
}

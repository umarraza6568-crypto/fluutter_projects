import 'package:dio/dio.dart';
import '../Model/weather_respond_model.dart';
class WeatherApiServices{
   final Dio dio =Dio();

   Future<WeatherResponseModel> getWeather(String city) async
   {
    try{
      final response = await dio.get('https://api.weatherapi.com/v1/forecast.json',
      queryParameters: {
        'key':'976085ed68464f0c84b194704250509',
        'q': city,
        'days':7
      }
      );
      return WeatherResponseModel.fromJson(response.data);
    }
    catch(e)
    {
        throw Exception("Failed to get $e");
    }
   }
}
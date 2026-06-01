import 'package:weather_app_tw/models/weather_data.dart';

sealed class WeatherState {
  const WeatherState();
}

class WeatherInitial extends WeatherState {
  const WeatherInitial();
}

class WeatherLoading extends WeatherState {
  const WeatherLoading();
}

class WeatherSuccess extends WeatherState {
  final WeatherData data;

  const WeatherSuccess({required this.data});
}

class WeatherError extends WeatherState {
  final String message;

  const WeatherError({required this.message});
}

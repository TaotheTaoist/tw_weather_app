import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app_tw/models/weather_state.dart';
import 'package:weather_app_tw/services/weather_service.dart';

class WeatherNotifier extends StateNotifier<WeatherState> {
  WeatherNotifier({WeatherService? service})
      : _service = service ?? WeatherService(),
        super(const WeatherInitial());

  final WeatherService _service;

  Future<void> search(String locationName) async {
    final trimmed = locationName.trim();

    if (trimmed.isEmpty) {
      state = const WeatherError(message: '請輸入城市名稱');
      return;
    }

    state = const WeatherLoading();

    try {
      final data = await _service.fetchWeather(trimmed);
      state = WeatherSuccess(data: data);
    } on LocationNotFoundException {
      state = const WeatherError(message: '找不到該城市，請確認城市名稱');
    } on InvalidResponseException {
      state = const WeatherError(message: '資料格式錯誤');
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.connectionError) {
        state = const WeatherError(message: '網路連線失敗，請稍後再試');
      } else {
        state = WeatherError(
          message: '網路連線失敗，請稍後再試 (${e.response?.statusCode ?? ''})',
        );
      }
    } catch (_) {
      state = const WeatherError(message: '發生未知錯誤，請稍後再試');
    }
  }

  void reset() => state = const WeatherInitial();
}

final weatherProvider =
    StateNotifierProvider<WeatherNotifier, WeatherState>(
  (ref) => WeatherNotifier(),
);

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:weather_app_tw/models/weather_data.dart';

class LocationNotFoundException implements Exception {
  const LocationNotFoundException();
}

class InvalidResponseException implements Exception {
  const InvalidResponseException();
}

class WeatherService {
  static const String _apiKey = String.fromEnvironment('CWA_API_KEY');
  static const String _baseUrl =
      'https://opendata.cwa.gov.tw/api/v1/rest/datastore/F-C0032-001';

  final Dio _dio;

  WeatherService({Dio? dio})
      : _dio = dio ??
            Dio(BaseOptions(
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 10),
            ));

  Future<WeatherData> fetchWeather(String locationName) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _baseUrl,
      queryParameters: {
        'Authorization': _apiKey,
        'locationName': locationName,
      },
    );

    final body = response.data;
    assert(() { debugPrint('=== CWA API Response ===\n$body\n========================'); return true; }());
    if (body == null) throw const InvalidResponseException();

    final records = body['records'];
    if (records == null || records is! Map<String, dynamic>) {
      throw const InvalidResponseException();
    }

    final List<dynamic>? locations = records['location'] as List<dynamic>?;

    if (locations == null || locations.isEmpty) {
      throw const LocationNotFoundException();
    }

    final locationJson = locations.first as Map<String, dynamic>?;
    if (locationJson == null) throw const InvalidResponseException();

    return WeatherData.fromJson(locationJson);
  }
}

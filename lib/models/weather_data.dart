class WeatherPeriod {
  final String startTime;
  final String endTime;
  final String weatherDescription;
  final int minTemperature;
  final int maxTemperature;
  final String rainProbability;

  const WeatherPeriod({
    required this.startTime,
    required this.endTime,
    required this.weatherDescription,
    required this.minTemperature,
    required this.maxTemperature,
    required this.rainProbability,
  });
}

class WeatherData {
  final String locationName;
  final List<WeatherPeriod> periods;

  const WeatherData({
    required this.locationName,
    required this.periods,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    final String locationName = json['locationName'] as String? ?? '未知地點';
    final List<dynamic> elements = json['weatherElement'] as List<dynamic>? ?? [];

    final Map<String, dynamic> elementMap = {
      for (final e in elements) (e['elementName'] as String): e,
    };

    final List<dynamic> wxTimes =
        (elementMap['Wx']?['time'] as List<dynamic>?) ?? [];
    final List<dynamic> popTimes =
        (elementMap['PoP']?['time'] as List<dynamic>?) ?? [];
    final List<dynamic> minTTimes =
        (elementMap['MinT']?['time'] as List<dynamic>?) ?? [];
    final List<dynamic> maxTTimes =
        (elementMap['MaxT']?['time'] as List<dynamic>?) ?? [];

    final int periodCount = wxTimes.length;
    final List<WeatherPeriod> periods = [];

    for (int i = 0; i < periodCount; i++) {
      final wx = wxTimes[i];
      final pop = i < popTimes.length ? popTimes[i] : null;
      final minT = i < minTTimes.length ? minTTimes[i] : null;
      final maxT = i < maxTTimes.length ? maxTTimes[i] : null;

      final String startTime = wx['startTime'] as String? ?? '';
      final String endTime = wx['endTime'] as String? ?? '';
      final String weatherDesc =
          wx['parameter']?['parameterName'] as String? ?? '—';
      final String rainProb =
          pop?['parameter']?['parameterName'] as String? ?? '—';
      final int minTemp = int.tryParse(
              minT?['parameter']?['parameterName'] as String? ?? '') ??
          0;
      final int maxTemp = int.tryParse(
              maxT?['parameter']?['parameterName'] as String? ?? '') ??
          0;

      periods.add(WeatherPeriod(
        startTime: startTime,
        endTime: endTime,
        weatherDescription: weatherDesc,
        minTemperature: minTemp,
        maxTemperature: maxTemp,
        rainProbability: rainProb,
      ));
    }

    return WeatherData(locationName: locationName, periods: periods);
  }
}

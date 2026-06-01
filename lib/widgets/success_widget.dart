import 'package:flutter/material.dart';
import 'package:weather_app_tw/models/weather_data.dart';

IconData _iconForWeather(String description) {
  if (description.contains('雷')) return Icons.thunderstorm_rounded;
  if (description.contains('雨')) return Icons.umbrella_rounded;
  if (description.contains('陰') || description.contains('多雲')) return Icons.cloud_rounded;
  if (description.contains('晴')) return Icons.wb_sunny_rounded;
  return Icons.cloud_queue_rounded;
}

Color _iconColorForWeather(String description) {
  if (description.contains('雷')) return const Color(0xFF7B1FA2);
  if (description.contains('雨')) return const Color(0xFF1565C0);
  if (description.contains('陰') || description.contains('多雲')) return const Color(0xFF546E7A);
  if (description.contains('晴')) return const Color(0xFFFF8F00);
  return const Color(0xFF546E7A);
}

Color _iconBgForWeather(String description) {
  if (description.contains('雷')) return const Color(0xFFF3E5F5);
  if (description.contains('雨')) return const Color(0xFFE3F2FD);
  if (description.contains('陰') || description.contains('多雲')) return const Color(0xFFECEFF1);
  if (description.contains('晴')) return const Color(0xFFFFF8E1);
  return const Color(0xFFECEFF1);
}

String _formatTime(String raw) {
  if (raw.length < 16) return raw;
  final parts = raw.split(' ');
  if (parts.length < 2) return raw;
  final datePart = parts[0].substring(5);
  final timePart = parts[1].substring(0, 5);
  return '$datePart $timePart';
}

class _PeriodCard extends StatelessWidget {
  const _PeriodCard({required this.period});
  final WeatherPeriod period;

  @override
  Widget build(BuildContext context) {
    final iconColor = _iconColorForWeather(period.weatherDescription);
    final iconBg = _iconBgForWeather(period.weatherDescription);
    final icon = _iconForWeather(period.weatherDescription);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    period.weatherDescription,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: Color(0xFF1A237E),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${_formatTime(period.startTime)} ～ ${_formatTime(period.endTime)}',
                    style: const TextStyle(fontSize: 12, color: Color(0xFF90A4AE)),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '${period.maxTemperature}°',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFE53935),
                        ),
                      ),
                      TextSpan(
                        text: ' / ${period.minTemperature}°',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF42A5F5),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.water_drop_rounded,
                        size: 13, color: Color(0xFF42A5F5)),
                    const SizedBox(width: 2),
                    Text(
                      period.rainProbability == '—'
                          ? '—'
                          : '${period.rainProbability}%',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF42A5F5),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SuccessWidget extends StatelessWidget {
  const SuccessWidget({super.key, required this.data});
  final WeatherData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFE8EAF6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.location_on_rounded,
                  color: Color(0xFF1565C0), size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.locationName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A237E),
                  ),
                ),
                const Text(
                  '36 小時天氣預報',
                  style: TextStyle(fontSize: 12, color: Color(0xFF90A4AE)),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),
        ...data.periods.map((p) => _PeriodCard(period: p)),
      ],
    );
  }
}

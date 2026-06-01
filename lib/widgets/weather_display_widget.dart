import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app_tw/models/weather_state.dart';
import 'package:weather_app_tw/providers/weather_provider.dart';
import 'package:weather_app_tw/widgets/error_widget.dart';
import 'package:weather_app_tw/widgets/initial_widget.dart';
import 'package:weather_app_tw/widgets/loading_widget.dart';
import 'package:weather_app_tw/widgets/success_widget.dart';

class WeatherDisplayWidget extends ConsumerWidget {
  const WeatherDisplayWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(weatherProvider);

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: _buildChild(state),
    );
  }

  Widget _buildChild(WeatherState state) {
    return switch (state) {
      WeatherInitial() => const InitialWidget(key: ValueKey('initial')),
      WeatherLoading() => const LoadingWidget(key: ValueKey('loading')),
      WeatherSuccess(:final data) => SuccessWidget(key: ValueKey(data.locationName), data: data),
      WeatherError(:final message) => WeatherErrorWidget(key: ValueKey(message), message: message),
    };
  }
}

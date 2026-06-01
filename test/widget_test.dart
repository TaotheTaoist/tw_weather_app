import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app_tw/main.dart';

void main() {
  testWidgets('App renders search bar and initial prompt', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: WeatherApp()),
    );

    // App bar title is present.
    expect(find.text('台灣天氣查詢'), findsWidgets);

    // Confirm button is present.
    expect(find.text('確認'), findsOneWidget);
  });
}

import 'package:flutter/material.dart';

class InitialWidget extends StatelessWidget {
  const InitialWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 320,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8E1),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFB300).withValues(alpha: 0.25),
                    blurRadius: 24,
                    spreadRadius: 4,
                  ),
                ],
              ),
              child: const Icon(
                Icons.wb_sunny_rounded,
                size: 52,
                color: Color(0xFFFFB300),
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              '查詢台灣天氣',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A237E),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '輸入城市名稱以查詢 36 小時天氣預報',
              style: TextStyle(fontSize: 14, color: Color(0xFF78909C)),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            const Text(
              '例如：臺北市、高雄市、臺中市',
              style: TextStyle(fontSize: 13, color: Color(0xFFB0BEC5)),
            ),
          ],
        ),
      ),
    );
  }
}

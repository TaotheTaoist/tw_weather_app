import 'package:flutter/material.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 320,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 52,
              height: 52,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: Color(0xFF1565C0),
              ),
            ),
            SizedBox(height: 24),
            Text(
              '正在查詢天氣資料',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A237E),
              ),
            ),
            SizedBox(height: 6),
            Text(
              '請稍候...',
              style: TextStyle(fontSize: 13, color: Color(0xFF90A4AE)),
            ),
          ],
        ),
      ),
    );
  }
}

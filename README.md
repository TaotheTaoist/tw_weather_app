
```
lib/
  main.dart                          # 應用程式入口、ProviderScope、MaterialApp
  providers/
    weather_provider.dart            # StateNotifier + StateNotifierProvider
  models/
    weather_state.dart               # 封閉類別：Initial / Loading / Success / Error
    weather_data.dart                # WeatherData & WeatherPeriod（來自 API JSON）
  services/
    weather_service.dart             # 基於 Dio 的 CWA API 客戶端
  widgets/
    search_bar_widget.dart           # 輸入框 + 確認按鈕（ConsumerStatefulWidget）
    weather_display_widget.dart      # 切換四種狀態畫面（ConsumerWidget）
    initial_widget.dart              # 提示使用者輸入城市
    loading_widget.dart              # 內嵌 CircularProgressIndicator
    success_widget.dart              # 天氣時段卡片
    error_widget.dart                # 錯誤圖示 + 錯誤訊息
```




API 金鑰只存放在後端伺服器的環境變數中，通常不會放在城市代碼理面

所以

執行：

flutter run --dart-define=CWA_API_KEY=CWA-1F8D4195-8FA0-44C6-91A8-F08F9106EA7F


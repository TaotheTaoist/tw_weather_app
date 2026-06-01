import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app_tw/providers/weather_provider.dart';

const List<String> _cities = [
  '臺北市', '新北市', '桃園市', '臺中市', '臺南市', '高雄市',
  '基隆市', '新竹市', '嘉義市',
  '新竹縣', '苗栗縣', '彰化縣', '南投縣', '雲林縣',
  '嘉義縣', '屏東縣', '宜蘭縣', '花蓮縣', '臺東縣',
  '澎湖縣', '金門縣', '連江縣',
];

class WeatherSearchBar extends ConsumerStatefulWidget {
  const WeatherSearchBar({super.key});

  @override
  ConsumerState<WeatherSearchBar> createState() => _WeatherSearchBarState();
}

class _WeatherSearchBarState extends ConsumerState<WeatherSearchBar> {
  TextEditingController? _autocompleteController;
  bool _hasText = false;

  void _onSearch(String value) {
    FocusScope.of(context).unfocus();
    ref.read(weatherProvider.notifier).search(value);
  }

  void _clearText() {
    _autocompleteController?.clear();
    setState(() => _hasText = false);
    ref.read(weatherProvider.notifier).reset();
  }

  @override
  Widget build(BuildContext context) {
    final inputDecoration = InputDecoration(
      hintText: '輸入城市名稱（例如：臺北市）',
      hintStyle: const TextStyle(color: Colors.white54, fontSize: 14),
      prefixIcon: const Icon(Icons.search_rounded, color: Colors.white70),
      suffixIcon: _hasText
          ? IconButton(
              icon: const Icon(Icons.close_rounded, color: Colors.white70, size: 18),
              onPressed: _clearText,
            )
          : null,
      filled: true,
      fillColor: const Color(0x26FFFFFF),
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        borderSide: BorderSide.none,
      ),
      enabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        borderSide: BorderSide(color: Color(0x40FFFFFF), width: 1),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        borderSide: BorderSide(color: Colors.white, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
    );

    return Row(
      children: [
        Expanded(
          child: Autocomplete<String>(
            optionsBuilder: (textEditingValue) {
              if (textEditingValue.text.isEmpty) return const [];
              final query = textEditingValue.text.replaceAll('台', '臺');
              return _cities.where((city) => city.contains(query));
            },
            onSelected: (city) {
              setState(() => _hasText = false);
              _onSearch(city);
            },
            fieldViewBuilder: (context, controller, focusNode, onSubmitted) {
              _autocompleteController = controller;
              return TextField(
                controller: controller,
                focusNode: focusNode,
                textInputAction: TextInputAction.search,
                style: const TextStyle(color: Colors.white, fontSize: 15),
                onChanged: (val) {
                  setState(() => _hasText = val.isNotEmpty);
                  ref.read(weatherProvider.notifier).reset();
                },
                onSubmitted: (_) => _onSearch(controller.text),
                decoration: inputDecoration,
              );
            },
            optionsViewBuilder: (context, onSelected, options) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  elevation: 8,
                  borderRadius: BorderRadius.circular(16),
                  shadowColor: Colors.black26,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 220),
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      shrinkWrap: true,
                      itemCount: options.length,
                      itemBuilder: (context, index) {
                        final city = options.elementAt(index);
                        return ListTile(
                          leading: const Icon(Icons.location_city_rounded,
                              color: Color(0xFF1565C0), size: 20),
                          title: Text(city,
                              style: const TextStyle(
                                  fontSize: 15, color: Color(0xFF1A237E))),
                          onTap: () => onSelected(city),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: () => _onSearch(_autocompleteController?.text ?? ''),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: const Color(0xFF1565C0),
            minimumSize: const Size(72, 52),
            elevation: 0,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
          ),
          child: const Text('確認',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}

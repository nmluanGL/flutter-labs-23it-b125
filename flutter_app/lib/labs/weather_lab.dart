import 'dart:async';

import 'package:flutter/material.dart';

import '../models/weather_service.dart';

class WeatherLab extends StatefulWidget {
  const WeatherLab({super.key});
  @override
  State<WeatherLab> createState() => _WeatherLabState();
}

class _WeatherLabState extends State<WeatherLab> {
  final controller = TextEditingController(text: 'Da Nang');
  final service = WeatherService();
  WeatherData? weather;
  bool loading = false;
  String? error;
  @override
  void initState() {
    super.initState();
    unawaited(search());
  }

  Future<void> search() async {
    if (loading) return;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      loading = true;
      error = null;
      weather = null;
    });
    try {
      final result = await service.search(controller.text);
      if (mounted) setState(() => weather = result);
    } on TimeoutException {
      if (mounted) {
        setState(() => error = 'Kết nối quá lâu. Kiểm tra mạng rồi thử lại.');
      }
    } catch (e) {
      if (mounted) {
        setState(
          () => error = e.toString().startsWith('Exception: ')
              ? e.toString().substring(11)
              : 'Không lấy được dữ liệu. Kiểm tra kết nối mạng và thử lại.',
        );
      }
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    controller.dispose();
    service.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(24),
    children: [
      Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              enabled: !loading,
              textInputAction: TextInputAction.search,
              decoration: const InputDecoration(
                labelText: 'Tên thành phố',
                hintText: 'Da Nang, Hanoi, London...',
              ),
              onSubmitted: (_) => unawaited(search()),
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filled(
            tooltip: 'Tìm thời tiết',
            onPressed: loading ? null : () => unawaited(search()),
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      const SizedBox(height: 32),
      if (loading)
        const Center(
          child: Column(
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 20),
              Text('Đang lấy thời tiết...'),
            ],
          ),
        ),
      if (error != null)
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Icon(Icons.cloud_off, size: 48),
                const SizedBox(height: 16),
                Text(error!, textAlign: TextAlign.center),
                TextButton(
                  onPressed: () => unawaited(search()),
                  child: const Text('Thử lại'),
                ),
              ],
            ),
          ),
        ),
      if (weather case final w?) ...[
        Text(
          w.city,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        Icon(
          w.code == 0
              ? Icons.wb_sunny
              : w.code >= 51
              ? Icons.umbrella
              : Icons.cloud,
          size: 100,
          color: Colors.amberAccent,
        ),
        Text(
          '${w.temperature.toStringAsFixed(1)}°C',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold),
        ),
        Text(
          w.description,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 24, color: Color(0xFF38BDF8)),
        ),
        const SizedBox(height: 24),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.thermostat),
                title: const Text('Cảm giác như'),
                trailing: Text('${w.feelsLike.toStringAsFixed(1)}°C'),
              ),
              ListTile(
                leading: const Icon(Icons.water_drop_outlined),
                title: const Text('Độ ẩm'),
                trailing: Text('${w.humidity}%'),
              ),
              ListTile(
                leading: const Icon(Icons.air),
                title: const Text('Tốc độ gió'),
                trailing: Text('${w.wind.toStringAsFixed(1)} km/h'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Thời điểm dữ liệu (giờ địa phương):\n${w.time.replaceFirst('T', ' ')}',
          textAlign: TextAlign.center,
        ),
      ],
      const SizedBox(height: 32),
      const Text(
        'Dữ liệu thời tiết: Open-Meteo (CC BY 4.0)\nTra cứu địa danh: GeoNames qua Open-Meteo',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white60),
      ),
    ],
  );
}

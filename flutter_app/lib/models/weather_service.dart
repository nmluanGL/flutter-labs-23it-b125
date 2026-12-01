import 'dart:convert';

import 'package:http/http.dart' as http;

class WeatherData {
  final String city, time;
  final double temperature, feelsLike, wind;
  final int humidity, code;
  const WeatherData({
    required this.city,
    required this.time,
    required this.temperature,
    required this.feelsLike,
    required this.wind,
    required this.humidity,
    required this.code,
  });
  String get description {
    if (code == 0) return 'Trời quang';
    if (code <= 3) return 'Có mây';
    if (code == 45 || code == 48) return 'Sương mù';
    if (code >= 95) return 'Mưa giông';
    if ((code >= 71 && code <= 77) || code == 85 || code == 86) {
      return 'Có tuyết';
    }
    if (code >= 51 && code <= 82) return 'Có mưa';
    return 'Thời tiết thay đổi';
  }
}

class WeatherService {
  final http.Client client;
  WeatherService({http.Client? client}) : client = client ?? http.Client();
  Future<Map<String, dynamic>> _get(Uri uri) async {
    final response = await client.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('Dịch vụ thời tiết trả lỗi ${response.statusCode}.');
    }
    final body = jsonDecode(response.body);
    if (body is! Map<String, dynamic>) {
      throw const FormatException('Dữ liệu không hợp lệ.');
    }
    if (body['error'] == true) {
      throw Exception('Dịch vụ thời tiết tạm thời không khả dụng.');
    }
    return body;
  }

  Future<WeatherData> search(String query) async {
    final name = query.trim();
    if (name.isEmpty) throw Exception('Vui lòng nhập tên thành phố.');
    final geo = await _get(
      Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
        'name': name,
        'count': '1',
        'language': 'vi',
        'format': 'json',
      }),
    );
    final results = geo['results'];
    if (results is! List || results.isEmpty) {
      throw Exception(
        'Không tìm thấy thành phố. Thử tên không dấu, ví dụ Da Nang.',
      );
    }
    final location = results.first as Map<String, dynamic>;
    final data = await _get(
      Uri.https('api.open-meteo.com', '/v1/forecast', {
        'latitude': '${location['latitude']}',
        'longitude': '${location['longitude']}',
        'current': 'temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,wind_speed_10m',
        'timezone': 'auto',
      }),
    );
    final current = data['current'] as Map<String, dynamic>;
    return WeatherData(
      city: '${location['name']}, ${location['country'] ?? ''}',
      time: '${current['time']}',
      temperature: (current['temperature_2m'] as num).toDouble(),
      feelsLike: (current['apparent_temperature'] as num).toDouble(),
      wind: (current['wind_speed_10m'] as num).toDouble(),
      humidity: (current['relative_humidity_2m'] as num).toInt(),
      code: (current['weather_code'] as num).toInt(),
    );
  }

  void close() => client.close();
}

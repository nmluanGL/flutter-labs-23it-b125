import 'package:flutter_test/flutter_test.dart';
import 'package:lab9_clima/models/weather_service.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test(
    'Weather geocodes encoded city name and parses live data schema',
    () async {
      var calls = 0;
      final service = WeatherService(
        client: MockClient((request) async {
          calls++;
          if (request.url.host == 'geocoding-api.open-meteo.com') {
            expect(request.url.queryParameters['name'], 'Đà Nẵng');
            return http.Response(
              '{"results":[{"name":"Da Nang","country":"Vietnam","latitude":16.05,"longitude":108.2}]}',
              200,
            );
          }
          expect(request.url.queryParameters['latitude'], '16.05');
          return http.Response(
            '{"current":{"time":"2026-12-01T09:00","temperature_2m":27.3,"apparent_temperature":30,"relative_humidity_2m":82,"weather_code":61,"wind_speed_10m":8}}',
            200,
          );
        }),
      );
      final weather = await service.search('Đà Nẵng');
      expect(calls, 2);
      expect(weather.temperature, 27.3);
      expect(weather.description, 'Có mưa');
      service.close();
    },
  );
  test('Weather handles missing city and server failure', () async {
    final missing = WeatherService(
      client: MockClient((_) async => http.Response('{}', 200)),
    );
    await expectLater(missing.search('unknown'), throwsException);
    missing.close();
    final failed = WeatherService(
      client: MockClient((_) async => http.Response('', 503)),
    );
    await expectLater(failed.search('Da Nang'), throwsException);
    failed.close();
  });
}

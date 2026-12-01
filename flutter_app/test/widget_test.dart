import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_labs_23it_b125/main.dart';
import 'package:flutter_labs_23it_b125/models/bmi_calculator.dart';
import 'package:flutter_labs_23it_b125/models/quiz_brain.dart';
import 'package:flutter_labs_23it_b125/models/story_brain.dart';
import 'package:flutter_labs_23it_b125/models/weather_service.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('BMI formula and category boundaries', () {
    expect(BmiCalculator.calculate(170, 60), closeTo(20.7612, .001));
    expect(BmiCalculator.category(18.49), 'Thiếu cân');
    expect(BmiCalculator.category(18.5), 'Bình thường');
    expect(BmiCalculator.category(25), 'Thừa cân');
    expect(BmiCalculator.category(30), 'Béo phì');
  });
  test('Quiz scores all questions, prevents extra answers and resets', () {
    final brain = QuizBrain();
    for (final q in QuizBrain.questions) {
      brain.answer(q.answer);
    }
    expect(brain.finished, isTrue);
    expect(brain.score, QuizBrain.questions.length);
    brain.answer(false);
    expect(brain.index, QuizBrain.questions.length);
    brain.reset();
    expect(brain.index, 0);
    expect(brain.score, 0);
    brain.answer(!brain.current.answer);
    expect(brain.score, 0);
  });
  test('Story branches reach each ending and reset', () {
    for (final route in [
      [true, true, true],
      [false, true],
      [false, false],
      [true, false, true],
    ]) {
      final brain = StoryBrain();
      for (final choice in route) {
        brain.choose(choice);
      }
      expect(brain.current.ending, isTrue);
      final ending = brain.index;
      brain.choose(true);
      expect(brain.index, ending);
      brain.reset();
      expect(brain.index, 0);
    }
  });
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
  testWidgets('Menu opens lab and returns; dice responds to a roll', (
    tester,
  ) async {
    await tester.pumpWidget(const LabsApp());
    expect(find.text('Nguyen Mai Luan  •  23IT.B125'), findsOneWidget);
    await tester.tap(find.text('Lab 3: Dice'));
    await tester.pumpAndSettle();
    expect(find.text('Số lần gieo: 0'), findsOneWidget);
    await tester.tap(find.text('Gieo xúc xắc'));
    await tester.pump();
    expect(find.text('Số lần gieo: 1'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('FLUTTER LABS'), findsOneWidget);
  });
  testWidgets('Quiz completes and restarts through the UI', (tester) async {
    await tester.pumpWidget(const LabsApp());
    await tester.scrollUntilVisible(find.text('Lab 6: Quizzler'), 200);
    await tester.tap(find.text('Lab 6: Quizzler'));
    await tester.pumpAndSettle();
    for (final q in QuizBrain.questions) {
      await tester.tap(find.text(q.answer ? 'ĐÚNG' : 'SAI'));
      await tester.pump();
    }
    expect(find.text('Bạn trả lời đúng 6/6 câu.'), findsOneWidget);
    await tester.tap(find.text('Làm lại'));
    await tester.pump();
    expect(find.text('Câu 1 / 6'), findsOneWidget);
  });
}



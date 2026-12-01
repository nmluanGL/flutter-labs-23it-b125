import 'package:flutter_test/flutter_test.dart';
import 'package:lab8_bmi_calculator/models/bmi_calculator.dart';

void main() {
  test('BMI formula and category boundaries', () {
    expect(BmiCalculator.calculate(170, 60), closeTo(20.7612, .001));
    expect(BmiCalculator.category(18.49), 'Thiếu cân');
    expect(BmiCalculator.category(18.5), 'Bình thường');
    expect(BmiCalculator.category(25), 'Thừa cân');
    expect(BmiCalculator.category(30), 'Béo phì');
  });
}

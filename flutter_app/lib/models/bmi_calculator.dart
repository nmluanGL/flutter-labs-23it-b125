class BmiCalculator {
  static double calculate(double heightCm, double weightKg) =>
      weightKg / ((heightCm / 100) * (heightCm / 100));
  static String category(double bmi) => bmi < 18.5
      ? 'Thiếu cân'
      : bmi < 25
      ? 'Bình thường'
      : bmi < 30
      ? 'Thừa cân'
      : 'Béo phì';
}

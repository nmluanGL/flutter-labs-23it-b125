import 'package:flutter_test/flutter_test.dart';
import 'package:lab3_diceapp/main.dart';

void main() {
  testWidgets('Standalone dice app updates roll count and valid total', (
    tester,
  ) async {
    await tester.pumpWidget(const LabApp());
    expect(find.text('Lab 3: Dice'), findsOneWidget);
    expect(find.text('Số lần gieo: 0'), findsOneWidget);
    await tester.tap(find.text('Gieo xúc xắc'));
    await tester.pump();
    expect(find.text('Số lần gieo: 1'), findsOneWidget);
    final total = find
        .textContaining('Tổng:')
        .evaluate()
        .single
        .widget
        .toString();
    expect(RegExp(r'Tổng: (?:[2-9]|1[0-2])').hasMatch(total), isTrue);
  });
}

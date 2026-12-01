import 'package:flutter_test/flutter_test.dart';
import 'package:lab6_quizzler/models/quiz_brain.dart';

void main() {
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
}

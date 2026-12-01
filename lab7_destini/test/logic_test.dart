import 'package:flutter_test/flutter_test.dart';
import 'package:lab7_destini/models/story_brain.dart';

void main() {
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
}

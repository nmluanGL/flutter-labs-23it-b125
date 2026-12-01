class Question {
  final String text;
  final bool answer;
  const Question(this.text, this.answer);
}

class QuizBrain {
  static const questions = [
    Question('Việt Nam nằm ở khu vực Đông Nam Á.', true),
    Question('Hành tinh gần Mặt Trời nhất là Trái Đất.', false),
    Question('Một byte gồm 8 bit.', true),
    Question('Thành phố Hồ Chí Minh là thủ đô Việt Nam.', false),
    Question('Flutter sử dụng ngôn ngữ Dart.', true),
    Question('Trái Đất quay xung quanh Mặt Trời.', true),
  ];
  final List<bool> results = [];
  int get index => results.length;
  bool get finished => index == questions.length;
  int get score => results.where((correct) => correct).length;
  Question get current => questions[index];
  void answer(bool value) {
    if (!finished) results.add(value == current.answer);
  }

  void reset() => results.clear();
}

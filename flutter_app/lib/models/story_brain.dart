class StoryNode {
  final String text;
  final String? first, second;
  final int? nextFirst, nextSecond;
  const StoryNode(
    this.text, [
    this.first,
    this.second,
    this.nextFirst,
    this.nextSecond,
  ]);
  bool get ending => nextFirst == null;
}

class StoryBrain {
  static const nodes = [
    StoryNode(
      'Trên đường khám phá núi rừng, bạn thấy một cây cầu cũ và một lối mòn dẫn vào rừng. Bạn chọn hướng nào?',
      'Đi qua cây cầu',
      'Theo lối mòn',
      1,
      2,
    ),
    StoryNode(
      'Cầu bắt đầu rung. Bạn nhận ra biển cảnh báo cạnh đầu cầu.',
      'Quay lại tìm đường khác',
      'Tiếp tục đi',
      2,
      3,
    ),
    StoryNode(
      'Bạn gặp người kiểm lâm đang trở về trạm. Trời sắp tối.',
      'Nhờ hướng dẫn về trạm',
      'Tiếp tục tự khám phá',
      4,
      5,
    ),
    StoryNode(
      'Một tấm ván gãy. May mắn bạn bám được lan can và quay lại bờ. Chuyến đi kết thúc, bạn rút ra bài học về sự cẩn trọng.',
    ),
    StoryNode(
      'Bạn về trạm an toàn và được nghe nhiều câu chuyện về khu rừng. Một hành trình đáng nhớ!',
    ),
    StoryNode(
      'Bạn tìm được một thác nước đẹp nhưng trời đã tối. Bạn dựng lều tại khu cắm trại được đánh dấu và trở về sáng hôm sau.',
    ),
  ];
  int index = 0;
  StoryNode get current => nodes[index];
  void choose(bool first) {
    final next = first ? current.nextFirst : current.nextSecond;
    if (next != null) index = next;
  }

  void reset() => index = 0;
}

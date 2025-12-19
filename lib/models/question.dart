class Question {
  final String text;
  final List<String> options;
  final int correctIndex;
  final String topic;

  Question({
    required this.text,
    required this.options,
    required this.correctIndex,
    required this.topic,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      text: json['text'] ?? '',
      options: List<String>.from(json['options'] ?? []),
      correctIndex: json['correctIndex'] ?? 0,
      topic: json['topic'] ?? 'general',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'options': options,
      'correctIndex': correctIndex,
      'topic': topic,
    };
  }
}
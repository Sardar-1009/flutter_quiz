import 'package:flutter_quiz/models/question.dart';


class QuizResult {
  final int totalQuestions;
  final int correctAnswers;
  final List<Question> questions;
  final List<int> userAnswers;
  final DateTime completedAt;

  QuizResult({
    required this.totalQuestions,
    required this.correctAnswers,
    required this.questions,
    required this.userAnswers,
    required this.completedAt,
  });

  double get percentage => totalQuestions > 0 
      ? (correctAnswers / totalQuestions) * 100 
      : 0;

  String get resultText {
    final percent = percentage;
    if (percent >= 90) return 'Отлично! 🎉';
    if (percent >= 70) return 'Хорошо! 👍';
    if (percent >= 50) return 'Удовлетворительно 👌';
    return 'Нужно подтянуть знания 📚';
  }

  String get detailedFeedback {
    final percent = percentage;
    if (percent >= 90) return 'Вы отлично знаете Flutter! Продолжайте в том же духе.';
    if (percent >= 70) return 'Хорошие знания! Есть небольшие пробелы для улучшения.';
    if (percent >= 50) return 'Неплохо! Рекомендуется повторить основные темы.';
    return 'Вам стоит углубиться в изучение Dart/Flutter. Начните с основ.';
  }
}
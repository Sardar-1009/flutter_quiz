import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_quiz/models/question.dart';

class QuizRepository {
  static const String _questionsPath = 'assets/questions.json';

  Future<List<Question>> loadQuestions() async {
    try {
      final jsonString = await rootBundle.loadString(_questionsPath);
      final List<dynamic> jsonList = json.decode(jsonString);
      
      return jsonList.map((json) => Question.fromJson(json)).toList();
    } catch (e) {
      print('Error loading questions: $e');
      throw Exception('Не удалось загрузить вопросы. Пожалуйста, проверьте подключение.');
    }
  }

  Future<List<Question>> getQuestionsByTopic(String topic, int count) async {
    final allQuestions = await loadQuestions();
    final filtered = allQuestions.where((q) => q.topic == topic).toList();
    
    // Если вопросов меньше, чем нужно, добавим случайные из других тем
    if (filtered.length < count) {
      final otherQuestions = allQuestions.where((q) => q.topic != topic).toList();
      filtered.addAll(otherQuestions.take(count - filtered.length));
    }
    
    // Перемешаем и вернем нужное количество
    filtered.shuffle();
    return filtered.take(count).toList();
  }

  Future<List<Question>> getMixedQuestions(int count) async {
    final allQuestions = await loadQuestions();
    allQuestions.shuffle();
    return allQuestions.take(count).toList();
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_quiz/data/quiz_repository.dart';
import 'package:flutter_quiz/models/question.dart';
import 'package:flutter_quiz/models/quiz_result.dart';

class QuizViewModel with ChangeNotifier {
  final QuizRepository _repository = QuizRepository();
  
  // Состояние
  List<Question> _questions = [];
  int _currentQuestionIndex = 0;
  List<int?> _userAnswers = [];
  bool _isLoading = false;
  String? _error;
  QuizResult? _result;
  
  // Геттеры с проверками на null
  List<Question> get questions => _questions;
  int get currentQuestionIndex => _currentQuestionIndex;
  int? get currentUserAnswer => _userAnswers.isNotEmpty && 
      _currentQuestionIndex < _userAnswers.length
      ? _userAnswers[_currentQuestionIndex] 
      : null;
  bool get isLoading => _isLoading;
  String? get error => _error;
  QuizResult? get result => _result;
  int get totalQuestions => _questions.length;
  bool get isLastQuestion => _questions.isNotEmpty && 
      _currentQuestionIndex == _questions.length - 1;
  bool get isQuizCompleted => _result != null;
  List<int?> get userAnswers => List<int?>.from(_userAnswers);
  
  // Загрузка вопросов
  Future<void> loadQuestions([String? topic]) async {
    try {
      _isLoading = true;
      _error = null;
      _questions = [];
      _currentQuestionIndex = 0;
      _userAnswers = [];
      _result = null;
      notifyListeners();
      
      final List<Question> loadedQuestions;
      
      if (topic != null) {
        loadedQuestions = await _repository.getQuestionsByTopic(topic, 10);
      } else {
        loadedQuestions = await _repository.getMixedQuestions(10);
      }
      
      _questions = loadedQuestions;
      _userAnswers = List<int?>.filled(_questions.length, null);
      _currentQuestionIndex = 0;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }
  
  // Выбор ответа
  void selectAnswer(int answerIndex) {
    if (_currentQuestionIndex < _userAnswers.length) {
      _userAnswers[_currentQuestionIndex] = answerIndex;
      notifyListeners();
    }
  }
  
  // Переход к следующему вопросу
  void nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      _currentQuestionIndex++;
      notifyListeners();
    } else {
      _completeQuiz();
    }
  }
  
  // Переход к предыдущему вопросу
  void previousQuestion() {
    if (_currentQuestionIndex > 0) {
      _currentQuestionIndex--;
      notifyListeners();
    }
  }
  
  // Завершение теста
  void _completeQuiz() {
    if (_questions.isEmpty) return;
    
    int correctAnswers = 0;
    
    for (int i = 0; i < _questions.length; i++) {
      if (i < _userAnswers.length && 
          _userAnswers[i] == _questions[i].correctIndex) {
        correctAnswers++;
      }
    }
    
    _result = QuizResult(
      totalQuestions: _questions.length,
      correctAnswers: correctAnswers,
      questions: List<Question>.from(_questions),
      userAnswers: List<int>.from(_userAnswers.map((a) => a ?? -1)),
      completedAt: DateTime.now(),
    );
    
    notifyListeners();
  }
  
  // Начать тест заново
  void restartQuiz() {
    _questions = [];
    _currentQuestionIndex = 0;
    _userAnswers = [];
    _result = null;
    _error = null;
    _isLoading = false;
    notifyListeners();
  }
  
  // Перейти к вопросу по индексу
  void goToQuestion(int index) {
    if (index >= 0 && index < _questions.length) {
      _currentQuestionIndex = index;
      notifyListeners();
    }
  }
}
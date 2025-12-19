import 'package:flutter/material.dart';
import 'package:flutter_quiz/models/quiz_result.dart';

class ResultScreen extends StatelessWidget {
  final QuizResult result;

  const ResultScreen({Key? key, required this.result}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Результаты теста'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Иконка результата
            Icon(
              _getResultIcon(result.percentage),
              size: 100,
              color: _getResultColor(result.percentage),
            ),
            
            const SizedBox(height: 20),
            
            // Заголовок результата
            Text(
              result.resultText,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: _getResultColor(result.percentage),
              ),
            ),
            
            const SizedBox(height: 10),
            
            // Процент правильных ответов
            Text(
              '${result.percentage.toStringAsFixed(1)}%',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 5),
            
            Text(
              '${result.correctAnswers} из ${result.totalQuestions} правильных ответов',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            
            const SizedBox(height: 30),
            
            // Детали результата
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Детали результатов:',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      result.detailedFeedback,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 20),
                    
                    // Статистика по темам
                    _buildTopicStatistics(context),
                  ],
                ),
              ),
            ),
            
            const Spacer(),
            
            // Кнопки действий
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context, 
                        '/', 
                        (route) => false
                      );
                    },
                    icon: const Icon(Icons.home),
                    label: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('На главную'),
                    ),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context, 
                        '/quiz', 
                        (route) => false
                      );
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('Пройти ещё раз'),
                    ),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopicStatistics(BuildContext context) {
    // Группируем вопросы по темам
    final topicStats = <String, int>{};
    
    for (int i = 0; i < result.questions.length; i++) {
      final topic = result.questions[i].topic;
      final isCorrect = result.userAnswers[i] == result.questions[i].correctIndex;
      
      topicStats[topic] = (topicStats[topic] ?? 0) + (isCorrect ? 1 : 0);
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Результаты по темам:',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ...topicStats.entries.map((entry) {
          final topic = entry.key;
          final correctCount = entry.value;
          final totalInTopic = result.questions
              .where((q) => q.topic == topic)
              .length;
          
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(_formatTopicName(topic)),
                ),
                Text('$correctCount/$totalInTopic'),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: LinearProgressIndicator(
                    value: totalInTopic > 0 ? correctCount / totalInTopic : 0,
                    backgroundColor: Colors.grey[200],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }

  String _formatTopicName(String topic) {
    switch (topic) {
      case 'dart_basics':
        return 'Dart основы';
      case 'widgets':
        return 'Виджеты';
      case 'project_structure':
        return 'Структура проекта';
      case 'architecture':
        return 'Архитектура';
      default:
        return topic;
    }
  }

  IconData _getResultIcon(double percentage) {
    if (percentage >= 90) return Icons.emoji_events;
    if (percentage >= 70) return Icons.thumb_up;
    if (percentage >= 50) return Icons.sentiment_satisfied;
    return Icons.sentiment_dissatisfied;
  }

  Color _getResultColor(double percentage) {
    if (percentage >= 90) return Colors.green;
    if (percentage >= 70) return Colors.lightGreen;
    if (percentage >= 50) return Colors.orange;
    return Colors.red;
  }
}
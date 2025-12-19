import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_quiz/viewmodels/quiz_viewmodel.dart';
import 'package:flutter_quiz/ui/screens/quiz_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Quiz'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Заголовок
            const SizedBox(height: 20),
            Text(
              'Добро пожаловать в Flutter Quiz!',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 10),
            
            Text(
              'Проверьте свои знания Dart и Flutter',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 40),
            
            // Иконка
            Icon(
              Icons.quiz,
              size: 100,
              color: Theme.of(context).primaryColor,
            ),
            
            const SizedBox(height: 40),
            
            // Блок с темами
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Темы теста:',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.black87, // Темный цвет текста
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        _TopicChip(label: 'Dart основы'),
                        _TopicChip(label: 'Виджеты'),
                        _TopicChip(label: 'Структура проекта'),
                        _TopicChip(label: 'Архитектура'),
                        _TopicChip(label: 'Навигация'),
                        _TopicChip(label: 'Асинхронность'),
                        _TopicChip(label: 'Работа с данными'),
                        _TopicChip(label: 'UI/Дизайн'),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Тест включает вопросы по всем темам',
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            
            const Spacer(),
            
            // Информация о тесте
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue[100]!),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Colors.blue[700],
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Тест содержит:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[800],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '• 10+ вопросов\n• 4 варианта ответа каждый\n• Результат с анализом',
                          style: TextStyle(
                            color: Colors.blue[700],
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            // Кнопка начала
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Создаем ViewModel и переходим на экран теста
                  final viewModel = QuizViewModel();
                  
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChangeNotifierProvider.value(
                        value: viewModel,
                        child: const QuizScreen(),
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.play_arrow),
                label: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Начать тест',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _TopicChip extends StatelessWidget {
  final String label;

  const _TopicChip({
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.grey[800], // Темный цвет текста
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
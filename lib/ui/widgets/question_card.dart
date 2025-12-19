import 'package:flutter/material.dart';
import 'package:flutter_quiz/models/question.dart';

class QuestionCard extends StatelessWidget {
  final Question question;
  final int questionNumber;
  final int totalQuestions;
  final int? selectedAnswer;
  final ValueChanged<int> onAnswerSelected;

  const QuestionCard({
    Key? key,
    required this.question,
    required this.questionNumber,
    required this.totalQuestions,
    required this.selectedAnswer,
    required this.onAnswerSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Заголовок с номером вопроса
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(
                    'Вопрос $questionNumber из $totalQuestions',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                Chip(
                  backgroundColor: _getTopicColor(question.topic),
                  label: Text(
                    _formatTopic(question.topic),
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Текст вопроса
            Text(
              question.text,
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Варианты ответов
            ...question.options.asMap().entries.map((entry) {
              final index = entry.key;
              final option = entry.value;
              
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _AnswerOption(
                  text: option,
                  isSelected: selectedAnswer == index,
                  onTap: () => onAnswerSelected(index),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
  
  Color _getTopicColor(String topic) {
    switch (topic) {
      case 'dart_basics':
        return Colors.blue;
      case 'widgets':
        return Colors.green;
      case 'project_structure':
        return Colors.orange;
      case 'architecture':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }
  
  String _formatTopic(String topic) {
    switch (topic) {
      case 'dart_basics':
        return 'Dart основы';
      case 'widgets':
        return 'Виджеты';
      case 'project_structure':
        return 'Структура';
      case 'architecture':
        return 'Архитектура';
      default:
        return topic;
    }
  }
}

class _AnswerOption extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const _AnswerOption({
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected 
              ? Theme.of(context).primaryColor.withOpacity(0.1)
              : Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected 
                ? Theme.of(context).primaryColor 
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected 
                    ? Theme.of(context).primaryColor 
                    : Colors.white,
                border: Border.all(
                  color: isSelected 
                      ? Theme.of(context).primaryColor 
                      : Colors.grey,
                ),
              ),
              child: isSelected
                  ? Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    )
                  : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 16,
                  color: isSelected 
                      ? Theme.of(context).primaryColor 
                      : Colors.black,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
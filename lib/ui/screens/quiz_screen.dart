import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_quiz/viewmodels/quiz_viewmodel.dart';
import 'package:flutter_quiz/ui/widgets/question_card.dart';
import 'package:flutter_quiz/ui/screens/result_screen.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Quiz'),
        centerTitle: true,
        actions: [
          Consumer<QuizViewModel>(
            builder: (context, viewModel, child) {
              if (viewModel.isQuizCompleted) {
                return IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: () {
                    viewModel.restartQuiz();
                    viewModel.loadQuestions();
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: Consumer<QuizViewModel>(
        builder: (context, viewModel, child) {
          // Автоматически загружаем вопросы если они еще не загружены
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (viewModel.questions.isEmpty && 
                !viewModel.isLoading && 
                viewModel.error == null) {
              viewModel.loadQuestions();
            }
          });

          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (viewModel.error != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Ошибка загрузки',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      viewModel.error!,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () => viewModel.loadQuestions(),
                      child: const Text('Попробовать снова'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (viewModel.questions.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.quiz, size: 64, color: Colors.grey),
                  const SizedBox(height: 20),
                  const Text('Вопросы не загружены'),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => viewModel.loadQuestions(),
                    child: const Text('Загрузить вопросы'),
                  ),
                ],
              ),
            );
          }

          if (viewModel.isQuizCompleted && viewModel.result != null) {
            return ResultScreen(result: viewModel.result!);
          }

          // Проверяем что currentQuestionIndex в допустимых пределах
          if (viewModel.currentQuestionIndex >= viewModel.questions.length) {
            return Center(
              child: Text('Ошибка: неверный индекс вопроса'),
            );
          }

          final currentQuestion = viewModel.questions[viewModel.currentQuestionIndex];

          return Column(
            children: [
              // Прогресс бар
              if (viewModel.totalQuestions > 0)
                LinearProgressIndicator(
                  value: (viewModel.currentQuestionIndex + 1) / 
                      viewModel.totalQuestions,
                  backgroundColor: Colors.grey[200],
                  minHeight: 4,
                ),
              
              // Карточка вопроса
              Expanded(
                child: SingleChildScrollView(
                  child: QuestionCard(
                    question: currentQuestion,
                    questionNumber: viewModel.currentQuestionIndex + 1,
                    totalQuestions: viewModel.totalQuestions,
                    selectedAnswer: viewModel.currentUserAnswer,
                    onAnswerSelected: viewModel.selectAnswer,
                  ),
                ),
              ),
              
              // Навигация между вопросами
              if (viewModel.totalQuestions > 1)
                _buildQuestionNavigation(viewModel, context),
              
              // Кнопки управления
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Кнопка назад
                    if (viewModel.currentQuestionIndex > 0)
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: viewModel.previousQuestion,
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Назад'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.all(16),
                          ),
                        ),
                      ),
                    
                    if (viewModel.currentQuestionIndex > 0) 
                      const SizedBox(width: 10),
                    
                    // Кнопка далее/завершить
                    Expanded(
                      flex: 2,
                      child: ElevatedButton.icon(
                        onPressed: viewModel.currentUserAnswer != null
                            ? viewModel.nextQuestion
                            : null,
                        icon: Icon(viewModel.isLastQuestion 
                            ? Icons.check 
                            : Icons.arrow_forward),
                        label: Text(viewModel.isLastQuestion 
                            ? 'Завершить тест' 
                            : 'Следующий вопрос'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.all(16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildQuestionNavigation(QuizViewModel viewModel, BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        border: const Border(
          top: BorderSide(color: Colors.grey, width: 1),
          bottom: BorderSide(color: Colors.grey, width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Вопросы:',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(
              viewModel.totalQuestions,
              (index) => GestureDetector(
                onTap: () => viewModel.goToQuestion(index),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: _getQuestionColor(viewModel, index, context),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: viewModel.currentQuestionIndex == index
                          ? Theme.of(context).primaryColor
                          : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: _getTextColor(viewModel, index, context),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getQuestionColor(QuizViewModel viewModel, int index, BuildContext context) {
    if (viewModel.currentQuestionIndex == index) {
      return Theme.of(context).primaryColor.withOpacity(0.1);
    }
    if (viewModel.userAnswers.isNotEmpty && 
        index < viewModel.userAnswers.length && 
        viewModel.userAnswers[index] != null) {
      return Colors.green[100]!;
    }
    return Colors.grey[200]!;
  }

  Color _getTextColor(QuizViewModel viewModel, int index, BuildContext context) {
    if (viewModel.currentQuestionIndex == index) {
      return Theme.of(context).primaryColor;
    }
    if (viewModel.userAnswers.isNotEmpty && 
        index < viewModel.userAnswers.length && 
        viewModel.userAnswers[index] != null) {
      return Colors.green[800]!;
    }
    return Colors.grey[600]!;
  }
}
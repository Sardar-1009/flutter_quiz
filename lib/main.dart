import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_quiz/viewmodels/quiz_viewmodel.dart';
import 'package:flutter_quiz/ui/screens/home_screen.dart';
import 'package:flutter_quiz/ui/screens/quiz_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Quiz - Иванов',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 4,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      // Убираем свойство home, используем только routes
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/quiz': (context) => ChangeNotifierProvider(
              create: (_) => QuizViewModel(),
              child: const QuizScreen(),
            ),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
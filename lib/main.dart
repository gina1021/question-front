import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/main_navigation_screen.dart';
import 'screens/family_connect_screen.dart';
import 'screens/question_screen.dart';
import 'screens/answer_screen.dart';
import 'screens/shared_answers_screen.dart';
import 'screens/album_screen.dart';

void main() {
  runApp(const QuestioningApp());
}

class QuestioningApp extends StatelessWidget {
  const QuestioningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Questioning',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFD6A5),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'MangoDdobak',
      ),
      home: const LoginScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/main': (context) => const MainNavigationScreen(),
        '/family-connect': (context) => const FamilyConnectScreen(),
        '/question': (context) => const QuestionScreen(),
        '/answer': (context) => const AnswerScreen(),
        '/shared-answers': (context) => const SharedAnswersScreen(),
        '/album': (context) => const AlbumScreen(),
      },
    );
  }
}

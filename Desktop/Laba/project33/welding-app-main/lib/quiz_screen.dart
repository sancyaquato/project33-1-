import 'package:flutter/material.dart';
import 'quiz_data.dart';

class QuizScreen extends StatefulWidget {
  final int videoIndex;
  final String videoTitle;

  const QuizScreen({super.key, required this.videoIndex, required this.videoTitle});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestionIndex = 0;
  int score = 0;
  bool isFinished = false;

  void answerQuestion(int selectedIndex) {
    final questions = videoQuizzes[widget.videoIndex] ?? [];
    if (selectedIndex == questions[currentQuestionIndex].correctAnswerIndex) {
      score++;
    }

    setState(() {
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
      } else {
        isFinished = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final questions = videoQuizzes[widget.videoIndex] ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        title: Text("ТЕСТ: ${widget.videoTitle}", style: const TextStyle(fontSize: 14, color: Colors.white)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: isFinished ? _buildResult(questions.length) : _buildQuiz(questions),
      ),
    );
  }

  Widget _buildQuiz(List<Question> questions) {
    final q = questions[currentQuestionIndex];
    return Column(
      children: [
        LinearProgressIndicator(
          value: (currentQuestionIndex + 1) / questions.length,
          backgroundColor: Colors.white10,
          color: Colors.orange,
        ),
        const SizedBox(height: 30),
        Text("Вопрос ${currentQuestionIndex + 1}/${questions.length}", style: const TextStyle(color: Colors.orange)),
        const SizedBox(height: 20),
        Text(q.text, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
        const SizedBox(height: 40),
        ...List.generate(q.options.length, (index) => _buildOption(index, q.options[index])),
      ],
    );
  }

  Widget _buildOption(int index, String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1E293B),
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () => answerQuestion(index),
        child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 16)),
      ),
    );
  }

  Widget _buildResult(int total) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.emoji_events, color: Colors.orange, size: 80),
          const SizedBox(height: 20),
          Text("Ваш результат: $score из $total", style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Вернуться к урокам"),
          )
        ],
      ),
    );
  }
}
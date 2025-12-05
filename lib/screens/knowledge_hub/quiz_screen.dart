import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestion = 0;
  int _score = 0;
  bool _quizCompleted = false;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'What time do most sanitation workers start their day?',
      'options': ['9 AM', '7 AM', '5 AM', '3 AM'],
      'correct': 2,
    },
    {
      'question': 'Which of these is a major challenge for street vendors?',
      'options': [
        'Too much legal protection',
        'Constant threat of eviction',
        'Too many holidays',
        'High salaries'
      ],
      'correct': 1,
    },
    {
      'question': 'What should you do when a delivery person arrives in bad weather?',
      'options': [
        'Complain about delay',
        'Tip generously and offer water',
        'Ignore them',
        'Rate them poorly'
      ],
      'correct': 1,
    },
  ];

  void _answerQuestion(int selectedIndex) {
    if (_questions[_currentQuestion]['correct'] == selectedIndex) {
      _score++;
    }

    if (_currentQuestion < _questions.length - 1) {
      setState(() {
        _currentQuestion++;
      });
    } else {
      setState(() {
        _quizCompleted = true;
      });
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentQuestion = 0;
      _score = 0;
      _quizCompleted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Knowledge Quiz',
          style: GoogleFonts.lora(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: _quizCompleted ? _buildResults() : _buildQuiz(),
    );
  }

  Widget _buildQuiz() {
    final question = _questions[_currentQuestion];

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Progress Indicator
          LinearProgressIndicator(
            value: (_currentQuestion + 1) / _questions.length,
            backgroundColor: AppColors.grey200,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primaryTeal),
          ),
          const SizedBox(height: 20),

          // Question Number
          Text(
            'Question ${_currentQuestion + 1} of ${_questions.length}',
            style: GoogleFonts.openSans(
              fontSize: 16,
              color: AppColors.grey600,
            ),
          ),
          const SizedBox(height: 20),

          // Question
          Text(
            question['question'],
            style: GoogleFonts.lora(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 30),

          // Options
          ...List.generate(
            (question['options'] as List).length,
            (index) => Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: ElevatedButton(
                onPressed: () => _answerQuestion(index),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  backgroundColor: AppColors.grey100,
                  foregroundColor: Colors.black87,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: AppColors.grey300),
                  ),
                ),
                child: Text(
                  question['options'][index],
                  style: GoogleFonts.openSans(fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResults() {
    final percentage = (_score / _questions.length * 100).round();
    final passed = percentage >= 70;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              passed ? Icons.celebration : Icons.emoji_events_outlined,
              size: 100,
              color: passed ? AppColors.success : AppColors.terraCotta,
            ),
            const SizedBox(height: 20),
            Text(
              passed ? 'Congratulations!' : 'Good Try!',
              style: GoogleFonts.lora(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'You scored $_score out of ${_questions.length}',
              style: GoogleFonts.openSans(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Text(
              '$percentage%',
              style: GoogleFonts.lora(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: passed ? AppColors.success : AppColors.terraCotta,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _restartQuiz,
              child: const Text('Try Again'),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back to Knowledge Hub'),
            ),
          ],
        ),
      ),
    );
  }
}
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/models/quiz.dart';
import 'package:flutter_application_1/models/quiz_attempt.dart';
import 'package:flutter_application_1/services/dummy_data_service.dart';

import 'package:flutter_application_1/view/quiz/quiz_attempt/widgets/quiz_attempt_app_bar.dart';
import 'package:flutter_application_1/view/quiz/quiz_attempt/widgets/quiz_navigation_bar.dart';
import 'package:flutter_application_1/view/quiz/quiz_attempt/widgets/quiz_question_page.dart';
import 'package:flutter_application_1/view/quiz/quiz_attempt/widgets/quiz_submit_dialog.dart';

import 'package:flutter_application_1/view/quiz/quiz_result/quiz_result_screen.dart';



class QuizAttemptScreen extends StatefulWidget {
  final String quizId;

  const QuizAttemptScreen({
    super.key,
    required this.quizId,
  });

  @override
  State<QuizAttemptScreen> createState() => _QuizAttemptScreenState();
}

class _QuizAttemptScreenState extends State<QuizAttemptScreen> {
  late final Quiz quiz;
  late final PageController _pageController;

  int _currentPage = 0;
  Map<String, String> selectedAnswers = {};

  int remainingSeconds = 0;
  Timer? _timer;

  QuizAttempt? currentAttempt;
  bool _isSubmitted = false;

  @override
  void initState() {
    super.initState();

    quiz = DummyDataService.getQuizById(widget.quizId);

    _pageController = PageController();
    _pageController.addListener(_onPageChanged);

    remainingSeconds = quiz.timeLimit * 60;

    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();

    _pageController.removeListener(_onPageChanged);
    _pageController.dispose();

    super.dispose();
  }

  void _onPageChanged() {
    if (!mounted || !_pageController.hasClients) return;

    if (_pageController.page != null) {
      setState(() {
        _currentPage = _pageController.page!.round();
      });
    }
  }

  void _navigateToPage(int page) {
    if (!_pageController.hasClients) return;

    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _startTimer() {
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted || _isSubmitted) {
          timer.cancel();
          return;
        }

        if (remainingSeconds > 0) {
          setState(() {
            remainingSeconds--;
          });
        } else {
          _submitQuiz();
        }
      },
    );
  }

  void _submitQuiz() {
    if (_isSubmitted) return;

    _isSubmitted = true;
    _timer?.cancel();

    final score = _calculateScore();

    currentAttempt = QuizAttempt(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      quizId: quiz.id,
      userId: 'current user id',
      answers: Map<String, String>.from(selectedAnswers),
      score: score,
      startedAt: DateTime.now().subtract(
        Duration(
          seconds: quiz.timeLimit * 60 - remainingSeconds,
        ),
      ),
      completedAt: DateTime.now(),
      timeSpent: quiz.timeLimit * 60 - remainingSeconds,
    );

    DummyDataService.saveQuizAttempt(currentAttempt!);

    Get.off(
      () => QuizResultScreen(
        attempt: currentAttempt!,
        quiz: quiz,
      ),
    );
  }

  int _calculateScore() {
    int score = 0;

    for (final question in quiz.questions) {
      if (selectedAnswers[question.id] ==
          question.correctOptionId) {
        score += question.points;
      }
    }

    return score;
  }

  void _selectAnswer(String questionId, String optionId) {
    if (_isSubmitted) return;

    setState(() {
      selectedAnswers[questionId] = optionId;
    });
  }

  String get formattedTime {
    final minutes = (remainingSeconds / 60).floor();
    final seconds = remainingSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.lightBackground,

      appBar: QuizAttemptAppBar(
        formattedTime: formattedTime,
        onSubmit: () => _showSubmitDialog(context),
      ),

      body: PageView.builder(
        controller: _pageController,
        physics: const BouncingScrollPhysics(),
        itemCount: quiz.questions.length,

        itemBuilder: (BuildContext context, int index) {
          final question = quiz.questions[index];

          return QuizQuestionPage(
            questionNumber: index + 1,
            totalQuestions: quiz.questions.length,
            question: question,
            selectedOptionId: selectedAnswers[question.id],
            onOptionSelected: (optionId) {
              _selectAnswer(question.id, optionId);
            },
          );
        },
      ),

      bottomNavigationBar: QuizNavigationBar(
        theme: theme,

        onPreviousPressed: _currentPage > 0
            ? () => _navigateToPage(_currentPage - 1)
            : null,

        onNextPressed:
            _currentPage < quiz.questions.length - 1
                ? () => _navigateToPage(_currentPage + 1)
                : null,

        isLastPage:
            _currentPage == quiz.questions.length - 1,
      ),
    );
  }

  Future<void> _showSubmitDialog(BuildContext context) async {
    if (_isSubmitted) return;

    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        final attempt = QuizAttempt(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          quizId: quiz.id,
          userId: 'current user id',
          answers: Map<String, String>.from(selectedAnswers),
          score: _calculateScore(),
          startedAt: DateTime.now().subtract(
            Duration(
              seconds: quiz.timeLimit * 60 - remainingSeconds,
            ),
          ),
          completedAt: DateTime.now(),
          timeSpent: quiz.timeLimit * 60 - remainingSeconds,
        );

        return QuizSubmitDialog(
          attempt: attempt,
          quiz: quiz,
        );
      },
    );
  }
}

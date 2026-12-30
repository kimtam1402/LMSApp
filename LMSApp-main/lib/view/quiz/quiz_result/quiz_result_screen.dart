
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/models/quiz.dart';
import 'package:flutter_application_1/models/quiz_attempt.dart';
import 'package:flutter_application_1/routes/app_routes.dart';

import 'package:flutter_application_1/view/quiz/quiz_result/widgets/quiz_score_card.dart';
import 'package:flutter_application_1/view/quiz/quiz_result/widgets/quiz_stats_card.dart';
import 'package:flutter_application_1/view/quiz/quiz_result/widgets/quiz_question_analysis.dart';

class QuizResultScreen extends StatelessWidget {
  final QuizAttempt attempt;
  final Quiz quiz;

  const QuizResultScreen({
    super.key,
    required this.attempt,
    required this.quiz,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Tính tổng điểm tối đa của bài Quiz
    final totalPoints = quiz.questions.fold<int>(
      0,
      (sum, question) => sum + question.points,
    );

    // Tính phần trăm điểm
    final percentage = totalPoints > 0
        ? ((attempt.score / totalPoints) * 100).round().clamp(0, 100)
        : 0;

    // Điều kiện đạt: từ 70% trở lên
    final isPassed = percentage >= 70;

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // App bar
            SliverAppBar(
              backgroundColor: AppColors.lightBackground,
              elevation: 0,
              pinned: true,
              leading: IconButton(
                onPressed: () {
                  Get.offAllNamed(
                    AppRoutes.main,
                    arguments: {
                      'initialIndex': 2,
                    },
                  );
                },
                icon: const Icon(
                  Icons.close,
                  color: AppColors.primary,
                ),
              ),
              title: Text(
                'Quiz Result',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              centerTitle: true,
            ),

            SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    // Quiz title
                    Text(
                      quiz.title,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      isPassed
                          ? 'You have successfully completed this quiz!'
                          : 'Keep practicing to improve your score!',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.secondary,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Score card
                    QuizScoreCard(
                      percentage: percentage,
                      isPassed: isPassed,
                    ),

                    const SizedBox(height: 20),

                    // Statistics card
                    QuizStatsCard(
                      quiz: quiz,
                      attempt: attempt,
                    ),

                    const SizedBox(height: 20),

                    // Question analysis
                    QuizQuestionAnalysis(
                      quiz: quiz,
                      attempt: attempt,
                    ),

                    const SizedBox(height: 24),

                    // Back to home button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Get.offAllNamed(
                            AppRoutes.main,
                            arguments: {
                              'initialIndex': 2,
                            },
                          );
                        },
                        icon: const Icon(Icons.home),
                        label: const Text('Back to Home'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                          ),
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
            ),
          ],
        ),
      ),
    );
  }
}

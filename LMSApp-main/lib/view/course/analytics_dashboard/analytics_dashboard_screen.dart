import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/models/analytics_data.dart';
import 'package:flutter_application_1/services/analytics_service.dart';
import 'package:flutter_application_1/view/course/analytics_dashboard/widgets/learning_streak_card.dart';
import 'package:flutter_application_1/view/course/analytics_dashboard/widgets/recommendations_card.dart';
import 'package:flutter_application_1/view/course/analytics_dashboard/widgets/skills_progress_card.dart';
import 'package:flutter_application_1/view/course/analytics_dashboard/widgets/weekly_progress_card.dart';

class AnalyticsDashboardScreen extends StatelessWidget {
  AnalyticsDashboardScreen({super.key});

  final _analyticsService = AnalyticsService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        title: const Text(
          'Learning Analytics',
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: FutureBuilder<AnalyticsData>(
        future: _analyticsService.getUserAnalytics('current_user_id'),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error loading analytics: ${snapshot.error}'),
            );
          }

          final analytics = snapshot.data;
          if (analytics == null) {
            return const Center(
              child: Text('No analytics data available.'),
            );
          }

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LearningStreakCard(learningStreak: analytics.learningStreak),
                  const SizedBox(height: 20),
                  WeeklyProgressCard(weeklyProgress: analytics.weeklyProgress),
                  const SizedBox(height: 20),
                  SkillsProgressCard(skillProgress: analytics.skillProgress),
                  const SizedBox(height: 20),
                  RecommendationsCard(
                    recommendations: analytics.recommendations,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class LearningStreakCard extends StatelessWidget {
  final Map<String, int> learningStreak;

  const LearningStreakCard({
    super.key,
    required this.learningStreak,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          AppColors.primary,
          AppColors.primary.withOpacity(0.8),
        ],
       begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ), // LinearGradient
      borderRadius: BorderRadius.circular(20),
      ), // BoxDecoration
      child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  '${learningStreak['current']} Day Streak! 🔥',
                  style: const TextStyle(
                       color: Colors.white,
                       fontSize: 24,
                       fontWeight: FontWeight.bold,
               ),
                ),
              ),
                     const SizedBox(height: 4),
                  Text(
                'Keep going! You\'re doing great!',
              style: TextStyle(
          color: Colors.white.withOpacity(0.8),
           fontSize: 14,
                ), // TextStyle
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
)
            ],
          ),
        ),
        const SizedBox(width: 12),
Container(
  padding: const EdgeInsets.symmetric(
    horizontal: 12,
    vertical: 6,
  ), // EdgeInsets.symmetric
  decoration: BoxDecoration(
    color: Colors.white.withOpacity(0.2),
    borderRadius: BorderRadius.circular(20),
  ), // BoxDecoration
  child: Text(
    'Best: ${learningStreak['longest']} days',
    style: const TextStyle(
      color: Colors.white,
    ),
  ),
),
      ],
    ),
  ]
      ),
  ); // Container
  }
}
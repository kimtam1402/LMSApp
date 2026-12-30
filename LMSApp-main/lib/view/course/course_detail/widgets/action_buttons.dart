// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import 'package:flutter_application_1/models/course.dart';
// import 'package:flutter_application_1/services/dummy_data_service.dart';
// import 'package:flutter_application_1/view/course/lesson_screen/widgets/lesson_screen.dart';

// class ActionButtons extends StatelessWidget {
//   final Course course;

//   const ActionButtons({
//     super.key,
//     required this.course,
//   });

//   void _startLearning() {
//     final isUnlocked =
//         DummyDataService.isCourseUnlocked(course.id);

//     // Kiểm tra khóa học Premium
//     if (course.isPremium && !isUnlocked) {
//       Get.toNamed(
//         '/payment',
//         arguments: {
//           'courseId': course.id,
//           'courseName': course.title,
//           'price': course.price,
//         },
//       );
//       return;
//     }

//     // Kiểm tra danh sách bài học
//     if (course.lessons.isEmpty) {
//       Get.snackbar(
//         'Thông báo',
//         'Khóa học chưa có bài học.',
//       );
//       return;
//     }

//     // Lấy bài học đầu tiên
//     final lesson = course.lessons.first;

//     // Chuyển sang màn hình học
//     Get.to(
//       () => LessonScreen(
//         lessonId: lesson.id,
//         videoUrl: lesson.videoUrl,
//         courseTitle: course.title,
//         duration: '${lesson.duration} phút',
//         description: lesson.description,
//         lessonSlidesUrl: lesson.resources.isNotEmpty
//             ? lesson.resources[0].url
//             : '',
//         exerciseFilesUrl: lesson.resources.length > 1
//             ? lesson.resources[1].url
//             : '',
//       ),
//       transition: Transition.rightToLeft,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isUnlocked =
//         DummyDataService.isCourseUnlocked(course.id);

//     return Row(
//       children: [
//         Expanded(
//           child: ElevatedButton.icon(
//             onPressed: _startLearning,
//             icon: const Icon(Icons.play_circle),
//             label: const Text('Start Learning'),
//           ),
//         ),

//         if (!course.isPremium || isUnlocked) ...[
//           const SizedBox(width: 12),

//           IconButton(
//             onPressed: () {
//               Get.snackbar(
//                 'Chat',
//                 'Chat feature coming soon!',
//               );
//             },
//             icon: const Icon(Icons.chat),
//           ),
//         ],
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/course.dart';
import 'package:flutter_application_1/routes/app_routes.dart';
import 'package:flutter_application_1/view/chat/chat_screen.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class ActionButtons extends StatelessWidget {
  final Course course;
  final bool isUnlocked;

  const ActionButtons({
    super.key,
    required this.course,
    required this.isUnlocked,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              if (course.isPremium && !isUnlocked) {
                // navigate to payment screen if the course is premium and not purchased
                Get.toNamed(
                  AppRoutes.payment,
                  arguments: {
                    'courseId': course.id,
                    'courseName': course.title,
                    'price': course.price,
                  },
                );
              } else {
                if (course.lessons.isNotEmpty) {
                  Get.toNamed(
                    AppRoutes.lesson.replaceFirst(
                      ':id',
                      course.lessons.first.id,
                    ),
                    parameters: {'courseId': course.id},
                  );
                }
                // Get.toNamed(
                //   AppRoutes.lesson.replaceAll('id', course.lessons.first.id),
                //   parameters: {'courseId': course.id},
                // );
              }
            },

            label: const Text('Start Learning'),

            icon: const Icon(Icons.play_circle),
          ),
        ),

        // only show chat button if course is not premium or if it's unlocked
        if (!course.isPremium || isUnlocked) ...[
          const SizedBox(width: 16),
          IconButton(
            onPressed: () => Get.to(
              () => ChatScreen(
                courseId: course.id,
                instructorId: course.instructorId,
                isTeacherView: false,
              ),
            ),

            icon: const Icon(Icons.chat),
          ),
        ],
      ],
    );
  }
}

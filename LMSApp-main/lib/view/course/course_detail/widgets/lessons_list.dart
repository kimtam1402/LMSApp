import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/course.dart';
import 'package:flutter_application_1/repositories/course_repository.dart';
import 'package:flutter_application_1/routes/app_routes.dart';
import 'package:flutter_application_1/view/course/course_detail/widgets/lesson_tile.dart';
import 'package:get/get.dart';

class LessonsList extends StatefulWidget {
  final String courseId;
  final bool isUnlocked;
  final VoidCallback? onLessonComplete;

  const LessonsList({
    super.key,
    required this.courseId,
    required this.isUnlocked,
    this.onLessonComplete,
  });

  @override
  State<LessonsList> createState() => _LessonsListState();
}

class _LessonsListState extends State<LessonsList> {
  final CourseRepository _courseRepository = CourseRepository();

  Course? _course;
  bool _isLoading = true;
  Set<String> _completedLessons = {};

  @override
  void initState() {
    super.initState();
    _loadCourse();
  }

  Future<void> _loadCourse() async {
    try {
      final course = await _courseRepository.getCourseDetail(widget.courseId);

      final completedLessons = await _courseRepository.getCompletedLessons(
        widget.courseId,
      );

      if (!mounted) return;

      setState(() {
        _course = course;
        _completedLessons = completedLessons;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Error loading lessons: $e');
      debugPrint('Course ID: ${widget.courseId}');

      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      Get.snackbar(
        'Error',
        'Failed to load course lessons: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_course == null || _course!.lessons.isEmpty) {
      return const Center(child: Text('No Lessons Available'));
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _course!.lessons.length,
      itemBuilder: (context, index) {
        final lesson = _course!.lessons[index];

        final bool isLocked =
            index > 0 &&
            !_completedLessons.contains(_course!.lessons[index - 1].id);

        final bool isCompleted = _completedLessons.contains(lesson.id);

        return LessonTile(
          title: lesson.title,
          duration: '${lesson.duration} min',
          isCompleted: isCompleted,
          isLocked: isLocked,
          isUnlocked: widget.isUnlocked,
          onTap: () async {
            if (_course!.isPremium && !widget.isUnlocked) {
              Get.snackbar(
                'Premium Course',
                'Please purchase this course first.',
              );
              return;
            }

            if (isLocked) {
              Get.snackbar(
                'Lesson Locked',
                'Please complete the previous lesson first.',
                backgroundColor: Colors.red,
                colorText: Colors.white,
                duration: const Duration(seconds: 3),
              );
              return;
            }

            await Get.toNamed(
              AppRoutes.lesson.replaceFirst(':id', lesson.id),
              parameters: {'courseId': widget.courseId},
            );

            if (!mounted) return;

            // Luôn tải lại tiến độ khi quay về danh sách
            await _loadCourse();
            widget.onLessonComplete?.call();
          },
        );
      },
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_application_1/models/course.dart';
// import 'package:flutter_application_1/repositories/course_repository.dart';
// import 'package:flutter_application_1/routes/app_routes.dart';
// import 'package:get/get.dart';

// import 'package:flutter_application_1/services/dummy_data_service.dart';
// import 'package:flutter_application_1/view/course/course_detail/widgets/lesson_tile.dart';
// import 'package:flutter_application_1/view/course/lesson_screen/widgets/lesson_screen.dart';

// class LessonsList extends StatefulWidget {
//   final String courseId;
//   final bool isUnlocked;
//   final VoidCallback? onLessonComplete;

//   const LessonsList({
//     super.key,
//     required this.courseId,
//     required this.isUnlocked,
//     this.onLessonComplete,
//   });

//   @override
//   State<LessonsList> createState() => _LessonsListState();
// }

// class _LessonsListState extends State<LessonsList> {
//   final CourseRepository _courseRepository = CourseRepository();
//   Course? _course;
//   bool _isLoading = true;
//   Set<String> _completedLessons = {};

//   @override
//   void initState() {
//     super.initState();
//     _loadCourse();
//   }

//   Future<void> _loadCourse() async {
//     try {
//       final course = await _courseRepository.getCourseDetail(widget.courseId);
//       final completedLessons =
//       await _courseRepository.getCompletedLessons(widget.courseId,
//       );
//       setState(() {
//       _course = course;
//       _completedLessons = completedLessons;
//       _isLoading = false;
//     });
//   } catch (e) {
//     setState(() {
//       _isLoading = false;
//     });
//     Get.snackbar(
//       'Error',
//       'Failed to load course lessons',
//       snackPosition: SnackPosition.BOTTOM,
//     );
// }
//   }

//   @override
//   Widget build(BuildContext context) {

//   if (_isLoading) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     if (_course == null) {
//       return Center(child: Text('No Lessons Available'));
//     }

//     return ListView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       itemCount: _course!.lessons.length,
//       itemBuilder: (context, index) {
//         final lesson = _course!.lessons[index];

//         final isLocked =
//             index > 0 &&
//             !DummyDataService.isLessonCompleted(
//               _course!.id,
//               _course!.lessons[index - 1].id,
//             );

//         final isCompleted = DummyDataService.isLessonCompleted(
//           _course!.id,
//           lesson.id,
//         );

//         return LessonTile(
//           title: lesson.title,
//           duration: '${lesson.duration} min',
//           isCompleted: isCompleted,
//           isLocked: isLocked,
//           isUnlocked: widget.isUnlocked,
//           onTap: () async {
//             if (_course!.isPremium && !widget.isUnlocked) {
//               Get.snackbar(
//                 'Premium Course',
//                 'Please purchase this course first.',
//               );
//               return;
//             }

//             if (isLocked) {
//               Get.snackbar(
//                 'Lesson Locked',
//                 'Please complete the previous lesson first.',
//                 backgroundColor: Colors.red,
//                 colorText: Colors.white,
//                 duration: const Duration(seconds: 3),
//               );
//               return;
//             } else {
//               // navigate to lesson screen
//               final result = await Get.toNamed(
//                 AppRoutes.lesson.replaceAll(':id', lesson.id),
//                 parameters: {'courseId': widget.courseId},
//               );

//               if (result == true) {
//                 widget.onLessonComplete?.call();
//               }
//             }

//             // Get.to(
//             //   () => LessonScreen(
//             //     lessonId: lesson.id,
//             //     videoUrl: lesson.videoUrl,
//             //     courseTitle: lesson.title,
//             //     duration: '${lesson.duration} minutes',
//             //     description: lesson.description,
//             //     lessonSlidesUrl:
//             //         lesson.resources.isNotEmpty
//             //             ? lesson.resources[0].url
//             //             : '',
//             //     exerciseFilesUrl:
//             //         lesson.resources.length > 1
//             //             ? lesson.resources[1].url
//             //             : '',
//             //   ),
//             //   transition: Transition.rightToLeft,
//             // );
//           },
//         );
//       },
//     );
//   }
// }

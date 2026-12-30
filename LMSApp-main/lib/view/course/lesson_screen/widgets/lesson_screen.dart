import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/video_controller.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/models/course.dart';
import 'package:flutter_application_1/models/lesson.dart';
import 'package:flutter_application_1/repositories/course_repository.dart';
import 'package:flutter_application_1/repositories/enrollment_repository.dart';
import 'package:flutter_application_1/view/course/lesson_screen/widgets/certificate_dialog.dart';
import 'package:flutter_application_1/view/course/lesson_screen/widgets/resource_tile.dart';
import 'package:get/get.dart';

class LessonScreen extends StatefulWidget {
  final String lessonId;

  const LessonScreen({super.key, required this.lessonId});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  late final LessonVideoController _videoController;

  // Thêm: lấy dữ liệu từ Firebase
  final CourseRepository _courseRepository = CourseRepository();

  // Đã sửa: khai báo Repository trong State
  final EnrollmentRepository _enrollmentRepository = EnrollmentRepository();

  Course? _course;
  bool _isLoading = true;
  bool _isCourseLoading = true;
  String? _courseError;

  @override
  void initState() {
    super.initState();

    _videoController = LessonVideoController(
      lessonId: widget.lessonId,

      canAccessPremium: (courseId) async {
        return await _enrollmentRepository.isEnrolled(courseId);
      },

      onLoadingChanged: (bool loading) {
        if (!mounted) return;

        setState(() => _isLoading = loading);
      },

      onCertificateEarned: (Course course) {
        if (mounted) {
          _showCertificateDialog(context, course);
        }
      },
    );

    _loadCourse();
  }

  // Lấy khóa học từ Firebase
  Future<void> _loadCourse() async {
    final String? courseId = Get.parameters['courseId'];

    if (courseId == null || courseId.isEmpty) {
      if (!mounted) return;

      setState(() {
        _courseError = 'Course ID not found';
        _isCourseLoading = false;
      });
      return;
    }

    try {
      final courses = await _courseRepository.getCourses();

      final course = courses.firstWhere((course) => course.id == courseId);

      if (!mounted) return;

      setState(() {
        _course = course;
        _isCourseLoading = false;
      });

      _videoController.initializeVideo();
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _courseError = e.toString();
        _isCourseLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  void _showCertificateDialog(BuildContext context, Course course) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CertificateDialog(
          course: course,
          onDownload: () => _downloadCertificate(course),
        );
      },
    );
  }

  void _downloadCertificate(Course course) {
    // Giữ nguyên chức năng thông báo chứng chỉ
    Get.snackbar(
      'Certificate Ready!',
      'Your certificate for ${course.title} has been generated',
      backgroundColor: AppColors.primary,
      colorText: Colors.white,
      duration: const Duration(seconds: 5),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    // Đang lấy khóa học
    if (_isCourseLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // Lỗi khi lấy khóa học
    if (_courseError != null) {
      return Scaffold(body: Center(child: Text(_courseError!)));
    }

    final Course? course = _course;

    if (course == null) {
      return const Scaffold(body: Center(child: Text('Course not found')));
    }

    // Tìm bài học theo lessonId
    Lesson? foundLesson;

    for (final item in course.lessons) {
      if (item.id == widget.lessonId) {
        foundLesson = item;
        break;
      }
    }

    if (foundLesson == null) {
      return const Scaffold(body: Center(child: Text('Lesson not found')));
    }

    final Lesson lesson = foundLesson;

    // Quyền truy cập Premium được kiểm tra trong LessonVideoController

    return Scaffold(
      body: Column(
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: _isLoading
                ? Container(
                    color: theme.colorScheme.surface,
                    child: const Center(child: CircularProgressIndicator()),
                  )
                : _videoController.chewieController != null
                ? Chewie(controller: _videoController.chewieController!)
                : Container(
                    color: theme.colorScheme.surface,
                    child: const Center(child: Text('Error loading video')),
                  ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lesson.title,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: theme.colorScheme.secondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${lesson.duration} minutes',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.secondary,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  Text(
                    'Description',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(lesson.description, style: theme.textTheme.bodyLarge),

                  const SizedBox(height: 24),

                  Text(
                    'Resources',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  ...lesson.resources.map<Widget>(
                    (Resource resource) => ResourceTile(
                      title: resource.title,
                      icon: _getIconForResourceType(resource.type),
                      onTap: () {},
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForResourceType(String type) {
    switch (type.toLowerCase()) {
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'zip':
        return Icons.folder_zip;
      default:
        return Icons.insert_drive_file;
    }
  }
}

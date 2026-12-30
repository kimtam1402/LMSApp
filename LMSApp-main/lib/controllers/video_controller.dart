import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import 'package:flutter_application_1/models/course.dart';
import 'package:flutter_application_1/routes/app_routes.dart';
import 'package:flutter_application_1/repositories/course_repository.dart';
import 'package:flutter_application_1/repositories/lesson_progress_repository.dart';

class LessonVideoController {
  VideoPlayerController? videoPlayerController;
  ChewieController? chewieController;

  bool isLoading = true;
  bool _isCompleted = false;
  bool _isDisposed = false;

  final String lessonId;
  final Function(bool) onLoadingChanged;
  final Function(Course) onCertificateEarned;

  // Hàm kiểm tra quyền học Premium từ hệ thống đăng ký
  final Future<bool> Function(String courseId)? canAccessPremium;

  final CourseRepository _courseRepository = CourseRepository();

  final LessonProgressRepository _progressRepository =
      LessonProgressRepository();

  Course? _course;
  String? _courseId;
  String? _userId;

  LessonVideoController({
    required this.lessonId,
    required this.onLoadingChanged,
    required this.onCertificateEarned,
    this.canAccessPremium,
  });

  void _setLoading(bool value) {
    isLoading = value;

    if (!_isDisposed) {
      onLoadingChanged(value);
    }
  }

  // ==========================
  // KHỞI TẠO VIDEO
  // ==========================
  Future<void> initializeVideo() async {
    _setLoading(true);

    try {
      final courseId = Get.parameters['courseId'];

      if (courseId == null || courseId.isEmpty) {
        throw Exception('Không tìm thấy courseId');
      }

      _courseId = courseId;
      _userId = FirebaseAuth.instance.currentUser?.uid;

      if (_userId == null) {
        throw Exception('Bạn chưa đăng nhập');
      }

      debugPrint('Course ID: $courseId');
      debugPrint('Lesson ID: $lessonId');

      // Lấy khóa học từ Firebase
      final course = await _courseRepository.getCourseDetail(courseId);

      if (_isDisposed) return;

      _course = course;

      debugPrint('Course found: ${course.title}');

      // Kiểm tra quyền học khóa học Premium
      if (course.isPremium) {
        final isUnlocked = await canAccessPremium?.call(courseId) ?? false;

        if (_isDisposed) return;

        if (!isUnlocked) {
          _setLoading(false);

          Get.back();

          Get.toNamed(
            AppRoutes.payment,
            arguments: {
              'courseId': courseId,
              'courseName': course.title,
              'price': course.price,
            },
          );

          return;
        }
      }

      // Tìm bài học theo ID
      final lesson = course.lessons.firstWhere(
        (lesson) => lesson.id == lessonId,
        orElse: () => throw Exception('Không tìm thấy bài học: $lessonId'),
      );

      debugPrint('Lesson found: ${lesson.title}');
      debugPrint('Video URL: ${lesson.videoStreamUrl}');

      // Kiểm tra bài học đã hoàn thành chưa
      _isCompleted = await _progressRepository.isLessonCompleted(
        userId: _userId!,
        courseId: courseId,
        lessonId: lessonId,
      );

      if (_isDisposed) return;

      // Khởi tạo video
      final video = VideoPlayerController.networkUrl(
        Uri.parse(lesson.videoStreamUrl),
      );

      videoPlayerController = video;

      await video.initialize();

      if (_isDisposed) return;

      // Khởi tạo Chewie
      chewieController = ChewieController(
        videoPlayerController: video,
        autoPlay: true,
        looping: false,
        aspectRatio: 16 / 9,
        allowFullScreen: true,
        allowMuting: true,
        errorBuilder: (context, errorMessage) {
          return const Center(
            child: Text(
              'Không thể phát video',
              style: TextStyle(color: Colors.red),
            ),
          );
        },
      );

      // Theo dõi tiến độ video
      video.addListener(onVideoProgressChanged);

      _setLoading(false);

      debugPrint('Video initialized successfully');
    } catch (e, stackTrace) {
      debugPrint('Error initializing video: $e');
      debugPrint('$stackTrace');

      _setLoading(false);
    }
  }

  // ==========================
  // THEO DÕI VIDEO
  // ==========================
  void onVideoProgressChanged() {
    if (_isDisposed || _isCompleted) return;

    final video = videoPlayerController;

    if (video == null || !video.value.isInitialized) {
      return;
    }

    if (video.value.isCompleted) {
      _isCompleted = true;

      markLessonAsCompleted();
    }
  }

  // ==========================
  // LƯU TIẾN ĐỘ FIREBASE
  // ==========================
  Future<void> markLessonAsCompleted() async {
    final courseId = _courseId;
    final userId = _userId;
    final course = _course;

    if (courseId == null || userId == null || course == null) {
      return;
    }

    try {
      // Lưu bài học đã hoàn thành
      await _progressRepository.markAsCompleted(
        userId: userId,
        courseId: courseId,
        lessonId: lessonId,
      );

      // Kiểm tra toàn bộ khóa học
      final allLessonsCompleted = await _progressRepository.isCourseCompleted(
        userId: userId,
        courseId: courseId,
        lessonIds: course.lessons.map((l) => l.id).toList(),
      );

      if (_isDisposed) return;

      debugPrint('All lessons completed: $allLessonsCompleted');

      if (allLessonsCompleted) {
        onCertificateEarned(course);
      } else {
        Get.snackbar(
          'Lesson Completed',
          'Bạn đã hoàn thành bài học!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      _isCompleted = false;
      debugPrint('Error saving progress: $e');
    }
  }

  // ==========================
  // GIẢI PHÓNG CONTROLLER
  // ==========================
  void dispose() {
    _isDisposed = true;

    videoPlayerController?.removeListener(onVideoProgressChanged);

    chewieController?.dispose();
    videoPlayerController?.dispose();

    chewieController = null;
    videoPlayerController = null;
  }
}

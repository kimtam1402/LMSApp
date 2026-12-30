import 'package:cloud_firestore/cloud_firestore.dart';

class LessonProgressRepository {
  final FirebaseFirestore _firestore;

  LessonProgressRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  // Tạo ID cố định cho mỗi tiến độ của học viên
  String _progressId(String userId, String courseId, String lessonId) {
    return '${userId}_${courseId}_$lessonId';
  }

  // Đánh dấu bài học đã hoàn thành
  Future<void> markAsCompleted({
    required String userId,
    required String courseId,
    required String lessonId,
  }) async {
    try {
      final docId = _progressId(userId, courseId, lessonId);

      await _firestore.collection('lesson_progress').doc(docId).set({
        'userId': userId,
        'courseId': courseId,
        'lessonId': lessonId,
        'isCompleted': true,
        'completedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      print('Đã hoàn thành lesson: $lessonId');
    } catch (e) {
      throw Exception('Failed to save lesson progress: $e');
    }
  }

  // Lấy danh sách bài học đã hoàn thành
  Future<Set<String>> getCompletedLessons({
    required String userId,
    required String courseId,
  }) async {
    try {
      final snapshot = await _firestore
          .collection('lesson_progress')
          .where('userId', isEqualTo: userId)
          .where('courseId', isEqualTo: courseId)
          .where('isCompleted', isEqualTo: true)
          .get();

      return snapshot.docs
          .map((doc) => doc.data()['lessonId'] as String)
          .toSet();
    } catch (e) {
      throw Exception('Failed to get lesson progress: $e');
    }
  }

  // Kiểm tra một bài học đã hoàn thành chưa
  Future<bool> isLessonCompleted({
    required String userId,
    required String courseId,
    required String lessonId,
  }) async {
    final docId = _progressId(userId, courseId, lessonId);

    final doc = await _firestore.collection('lesson_progress').doc(docId).get();

    return doc.data()?['isCompleted'] == true;
  }

  // Kiểm tra đã hoàn thành toàn bộ khóa học chưa
  Future<bool> isCourseCompleted({
    required String userId,
    required String courseId,
    required List<String> lessonIds,
  }) async {
    if (lessonIds.isEmpty) return false;

    final completedLessons = await getCompletedLessons(
      userId: userId,
      courseId: courseId,
    );

    return lessonIds.every((id) => completedLessons.contains(id));
  }

  // Tính phần trăm tiến độ khóa học
  Future<double> getCourseProgress({
    required String userId,
    required String courseId,
    required List<String> lessonIds,
  }) async {
    if (lessonIds.isEmpty) return 0;

    final completedLessons = await getCompletedLessons(
      userId: userId,
      courseId: courseId,
    );

    final completedCount = lessonIds
        .where((id) => completedLessons.contains(id))
        .length;

    return completedCount / lessonIds.length;
  }
}

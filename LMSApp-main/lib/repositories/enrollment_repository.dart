import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EnrollmentRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Lưu quyền học sau khi thanh toán
  Future<void> enrollCourse(String courseId) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;

    if (userId == null) {
      throw Exception('Bạn chưa đăng nhập');
    }

    final docId = '${userId}_$courseId';

    await _firestore.collection('enrollments').doc(docId).set({
      'userId': userId,
      'courseId': courseId,
      'status': 'completed',
      'enrolledAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // Kiểm tra người dùng đã mua khóa học chưa
  Future<bool> isEnrolled(String courseId) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;

    if (userId == null) return false;

    final docId = '${userId}_$courseId';

    final doc = await _firestore.collection('enrollments').doc(docId).get();

    return doc.exists && doc.data()?['status'] == 'completed';
  }
}

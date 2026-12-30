import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/repositories/enrollment_repository.dart';
import 'package:flutter_application_1/view/course/payment/widgets/payment_success_dialog.dart';

class PaymentService {
  static final EnrollmentRepository _enrollmentRepository =
      EnrollmentRepository();

  static Future<void> processPayment({
    required GlobalKey<FormState> formKey,
    required String courseId,
  }) async {
    if (formKey.currentState == null || !formKey.currentState!.validate()) {
      return;
    }

    try {
      // Hiển thị loading
      Get.dialog(
        const Center(child: CircularProgressIndicator(color: Colors.white)),
        barrierDismissible: false,
      );

      // Giả lập thanh toán thành công
      await Future.delayed(const Duration(seconds: 2));

      // Lưu quyền học vào Firebase
      await _enrollmentRepository.enrollCourse(courseId);

      // Đóng loading
      if (Get.isDialogOpen == true) {
        Get.back();
      }

      // Hiển thị thông báo thành công
      Get.dialog(
        PaymentSuccessDialog(courseId: courseId),
        barrierDismissible: false,
      );
    } catch (e) {
      if (Get.isDialogOpen == true) {
        Get.back();
      }

      Get.snackbar(
        'Payment Error',
        'Thanh toán thất bại: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}

import 'package:flutter_application_1/main_screen.dart';
import 'package:flutter_application_1/routes/app_routes.dart';

import 'package:flutter_application_1/models/quiz.dart';
import 'package:flutter_application_1/models/quiz_attempt.dart';

import 'package:flutter_application_1/view/auth/forgot_password.dart';
import 'package:flutter_application_1/view/auth/login_screen.dart';
import 'package:flutter_application_1/view/auth/register.dart';
import 'package:flutter_application_1/view/chat/chat_list_screen.dart';
import 'package:flutter_application_1/view/course/analytics_dashboard/analytics_dashboard_screen.dart';
import 'package:flutter_application_1/view/help_and_support/help_and_support_screen.dart';
import 'package:flutter_application_1/view/privacy_&_terms_conditions/privacy_policy_screen.dart';
import 'package:flutter_application_1/view/privacy_&_terms_conditions/terms_conditions_screen.dart';

import 'package:flutter_application_1/view/course/course_detail/course_detail_screen.dart';
import 'package:flutter_application_1/view/course/course_list/course_list_screen.dart';
import 'package:flutter_application_1/view/course/lesson_screen/widgets/lesson_screen.dart';
import 'package:flutter_application_1/view/course/payment/payment_screen.dart';

import 'package:flutter_application_1/view/home/home_screen.dart';
import 'package:flutter_application_1/view/notifications/notifications_screen.dart';
import 'package:flutter_application_1/view/onboarding/onboarding_screen.dart';
import 'package:flutter_application_1/view/profile/profile_screen.dart';
import 'package:flutter_application_1/view/profile/edit_profile_screen.dart';
import 'package:flutter_application_1/view/quiz/quiz_attempt/quiz_attempt_screen.dart';
import 'package:flutter_application_1/view/quiz/quiz_list/quiz_list_screen.dart';
import 'package:flutter_application_1/view/quiz/quiz_result/quiz_result_screen.dart';
import 'package:flutter_application_1/view/settings/settings_screen.dart';

import 'package:flutter_application_1/view/splash/splash_screen.dart';
import 'package:flutter_application_1/view/teacher/create_course/create_course_screen.dart';
import 'package:flutter_application_1/view/teacher/my_courses/my_courses_screen.dart';
import 'package:flutter_application_1/view/teacher/student_progress/student_progres_screen.dart';
import 'package:flutter_application_1/view/teacher/teacher_analytics/teacher_analytics_screen.dart';
import 'package:flutter_application_1/view/teacher/teacher_home/teacher_home_screen.dart';

import 'package:get/get.dart';

class AppPages {
  static final List<GetPage> pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.onboarding, page: () => const OnboardingScreen()),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(name: AppRoutes.register, page: () => const RegisterScreen()),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordScreen(),
    ),
    GetPage(
      name: AppRoutes.main,
      page: () => MainScreen(
        initialIndex: Get.arguments is Map<String, dynamic>
            ? (Get.arguments as Map<String, dynamic>)['initialIndex'] as int?
            : null,
      ),
    ),
    GetPage(name: AppRoutes.home, page: () => HomeScreen()),
    GetPage(
      name: AppRoutes.courseList,
      page: () {
        final args = Get.arguments as Map<String, dynamic>?;
        return CourseListScreen(
          categoryId: args?['category'] as String?,
          categoryName: args?['categoryName'] as String?,
        );
      },
    ),
    GetPage(
      name: '/course/:id',
      page: () => CourseDetailScreen(courseId: Get.parameters['id'] ?? ''),
    ),
    GetPage(name: AppRoutes.quizList, page: () => const QuizListScreen()),
    GetPage(
      name: '/quiz/:id',
      page: () => QuizAttemptScreen(quizId: Get.parameters['id'] ?? ''),
    ),
    GetPage(
      name: '/quiz-result',
      page: () {
        final arguments = Get.arguments as Map<String, dynamic>;
        return QuizResultScreen(
          attempt: arguments['attempt'] as QuizAttempt,
          quiz: arguments['quiz'] as Quiz,
        );
      },
    ),
    GetPage(
      name: AppRoutes.lesson,
      page: () => LessonScreen(lessonId: Get.parameters['id'] ?? ''),
    ),
    GetPage(
      name: AppRoutes.payment,
      page: () {
        final arguments = Get.arguments as Map<String, dynamic>;
        return PaymentScreen(
          courseId: arguments['courseId'] as String,
          courseName: arguments['courseName'] as String,
          price: (arguments['price'] as num).toDouble(),
        );
      },
    ),
    GetPage(name: AppRoutes.profile, page: () => const ProfileScreen()),
    GetPage(name: AppRoutes.editProfile, page: () => const EditProfileScreen()),
    GetPage(name: AppRoutes.analytics, page: () => AnalyticsDashboardScreen()),
    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationsScreen(),
    ),
    GetPage(name: AppRoutes.settings, page: () => const SettingsScreen()),
    GetPage(
      name: AppRoutes.privacyPolicy,
      page: () => const PrivacyPolicyScreen(),
    ),
    GetPage(
      name: AppRoutes.termsConditions,
      page: () => const TermsConditionsScreen(),
    ),
    GetPage(
      name: AppRoutes.helpSupport,
      page: () => const HelpAndSupportScreen(),
    ),
    GetPage(name: AppRoutes.teacherHome, page: () => const TeacherHomeScreen()),
    GetPage(name: AppRoutes.myCourses, page: () => const MyCoursesScreen()),
    GetPage(
      name: AppRoutes.createCourse,
      page: () => const CreateCourseScreen(),
    ),
    GetPage(
      name: AppRoutes.teacherAnalytics,
      page: () => const TeacherAnalyticsScreen(),
    ),
    GetPage(
      name: AppRoutes.studentProgress,
      page: () => const StudentProgressScreen(),
    ),
    GetPage(name: AppRoutes.teacherChats, page: () => const ChatListScreen()),
  ];
}

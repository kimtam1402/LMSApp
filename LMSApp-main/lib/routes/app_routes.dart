import 'package:flutter/material.dart';

import 'package:flutter_application_1/main_screen.dart';
import 'package:flutter_application_1/view/help_and_support/help_and_support_screen.dart';
import 'package:flutter_application_1/view/privacy_&_terms_conditions/privacy_policy_screen.dart';
import 'package:flutter_application_1/view/privacy_&_terms_conditions/terms_conditions_screen.dart';
import 'package:flutter_application_1/models/quiz.dart';
import 'package:flutter_application_1/models/quiz_attempt.dart';

import 'package:flutter_application_1/view/auth/forgot_password.dart';
import 'package:flutter_application_1/view/auth/login_screen.dart';
import 'package:flutter_application_1/view/auth/register.dart';
import 'package:flutter_application_1/view/chat/chat_list_screen.dart';
import 'package:flutter_application_1/view/course/analytics_dashboard/analytics_dashboard_screen.dart';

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

class AppRoutes {
  // Main
  static const String main = '/main';

  // Auth routes
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgotPassword';
  static const String home = '/home';

  // Course routes
  static const String courseList = '/courses';
  static const String courseDetail = '/course/:id';
  static const String payment = '/payment';
  static const String analytics = '/analytics';
  static const String lesson = '/lesson/:id';

  // Quiz routes
  static const String quizList = '/quizzes';
  static const String quizAttempt = '/quiz/:id';
  static const String quizResult = '/quiz/result';

  // Profile
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';
  static const String notifications = '/notifications';
  static const String settings = '/settings';
  static const String privacyPolicy = '/privacy-policy';
  static const String termsConditions = '/terms-conditions';
  static const String helpSupport = '/help-support';

  // Teacher
  static const String teacherHome = '/teacher/home';
  static const String myCourses = '/teacher/courses';
  static const String teacherChats = '/teacher/chats';
  static const String createCourse = '/teacher/courses/create';
  static const String teacherAnalytics = '/teacher/analytics';
  static const String studentProgress = '/teacher/students';

  static Route<dynamic> onGenerateRoute(RouteSettings setting) {
    switch (setting.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());

      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());

      case main:
        return MaterialPageRoute(
          builder: (_) => MainScreen(
            initialIndex: setting.arguments is Map
                ? (setting.arguments as Map)['initialIndex'] as int?
                : null,
          ),
        );

      case home:
        return MaterialPageRoute(builder: (_) => HomeScreen());

      case teacherHome:
        return MaterialPageRoute(builder: (_) => const TeacherHomeScreen());
      case teacherChats:
        return MaterialPageRoute(builder: (_) => const ChatListScreen());
      case myCourses:
        return MaterialPageRoute(builder: (_) => const MyCoursesScreen());
      case studentProgress:
        return MaterialPageRoute(builder: (_) => const StudentProgressScreen());
      case createCourse:
        return MaterialPageRoute(builder: (_) => const CreateCourseScreen());
      case teacherAnalytics:
        return MaterialPageRoute(
          builder: (_) => const TeacherAnalyticsScreen(),
        );

      case courseList:
        final args = setting.arguments as Map<String, dynamic>?;

        return MaterialPageRoute(
          builder: (_) => CourseListScreen(
            categoryId: args?['category'] as String?,
            categoryName: args?['categoryName'] as String?,
          ),
        );

      case courseDetail:
        final String courseId =
            (setting.arguments?.toString() ??
                    Uri.parse(setting.name ?? '').pathSegments.last)
                .replaceAll(':', '')
                .trim();

        return MaterialPageRoute(
          settings: setting,
          builder: (_) => CourseDetailScreen(courseId: courseId),
        );

      case quizList:
        return MaterialPageRoute(builder: (_) => const QuizListScreen());

      case quizAttempt:
        final quizId = setting.arguments as String?;

        return MaterialPageRoute(
          builder: (_) => QuizAttemptScreen(quizId: quizId ?? ''),
        );

      // Quiz result route
      case quizResult:
        final args = setting.arguments as Map<String, dynamic>;

        final attempt = args['attempt'] as QuizAttempt;
        final quiz = args['quiz'] as Quiz;

        return MaterialPageRoute(
          builder: (_) => QuizResultScreen(attempt: attempt, quiz: quiz),
        );

      case lesson:
        final lessonId = setting.arguments as String?;

        return MaterialPageRoute(
          builder: (_) => LessonScreen(lessonId: lessonId ?? ''),
        );

      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());
      case notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsScreen());
      case settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      case privacyPolicy:
        return MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen());
      case termsConditions:
        return MaterialPageRoute(builder: (_) => const TermsConditionsScreen());
      case helpSupport:
        return MaterialPageRoute(builder: (_) => const HelpAndSupportScreen());
      case analytics:
        return MaterialPageRoute(builder: (_) => AnalyticsDashboardScreen());
      case payment:
        final args = setting.arguments as Map<String, dynamic>;

        return MaterialPageRoute(
          builder: (_) => PaymentScreen(
            courseId: args['courseId'] ?? '',
            courseName: args['courseName'] ?? '',
            price: (args['price'] as num?)?.toDouble() ?? 0.0,
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found!'))),
        );
    }
  }
}

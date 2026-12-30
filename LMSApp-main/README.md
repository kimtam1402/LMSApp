# 🎓 E-Learning App

## 1. Project Overview

E-Learning App is a cross-platform personal learning management application developed using Flutter, Dart, and Firebase.

The application helps students manage their learning activities, explore courses, watch video lessons, track learning progress, and access learning materials.

The system also provides tools for instructors to manage courses, lessons, and student learning activities.

## 2. Features

### 👨‍🎓 Student Features

- User registration and login.
- Manage personal profiles.
- Browse and search for courses.
- View course details and lesson information.
- Enroll in courses.
- Watch video lessons.
- Access learning materials.
- Track learning progress.
- View completed and ongoing courses.
- Take quizzes and receive certificates.

### 👩‍🏫 Instructor Features

- Manage instructor profiles.
- Create and manage courses.
- Add and update lessons.
- Manage learning materials.
- Monitor student progress.
- View student engagement statistics.

### 🔐 Authentication

- User registration.
- User login and logout.
- Role-based access control.
- Firebase Authentication integration.

## 3. Technology Stack

### Frontend

- Flutter
- Dart
- Material Design
- GetX
- Flutter BLoC
- Cached Network Image
- Video Player
- Chewie
- FL Chart

### Backend and Database

- Firebase Authentication
- Cloud Firestore
- Firebase Storage

### Development Tools

- Visual Studio Code
- Android Studio
- Git & GitHub
- Flutter SDK

## 4. Supported Platforms

- Android
- Web
- Windows
- iOS (requires macOS for building and testing)

## 5. Project Structure

```text
elearning-app/
├── android/
├── ios/
├── web/
├── windows/
├── assets/
├── lib/
│   ├── bloc/
│   ├── controllers/
│   ├── core/
│   ├── models/
│   ├── routes/
│   ├── screens/
│   ├── services/
│   ├── widgets/
│   └── main.dart
├── test/
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## 6. Installation Instructions

### Step 1: Clone the repository

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
```

### Step 2: Open the project

Open the project folder in Visual Studio Code.

### Step 3: Install dependencies

```bash
flutter pub get
```

### Step 4: Check Flutter environment

```bash
flutter doctor
```

### Step 5: Configure Firebase

1. Create a project in Firebase Console.
2. Register your application.
3. Enable Firebase Authentication.
4. Configure Cloud Firestore.
5. Configure Firebase Storage if required.
6. Connect the Flutter application to Firebase.

### Step 6: Run the application

```bash
flutter run
```

To run on Chrome:

```bash
flutter run -d chrome
```

To run on an Android emulator:

```bash
flutter run -d android
```

## 7. Testing Instructions

### Student Testing

1. Register a new account.
2. Log in to the application.
3. Browse available courses.
4. Select and enroll in a course.
5. Open and watch video lessons.
6. Check learning progress.
7. View personal profile.

### Instructor Testing

1. Log in with an instructor account.
2. Open the instructor dashboard.
3. Manage courses and lessons.
4. View student statistics.

## 8. Screenshots

Add application screenshots to the `screenshots` folder.

Suggested screenshots:

- Splash Screen
- Onboarding Screen
- Login Screen
- Register Screen
- Home Screen
- Course List
- Course Detail
- Lesson Video Player
- Student Profile
- Instructor Dashboard

## 9. Future Improvements

- Push notifications.
- Offline learning support.
- AI-powered course recommendations.
- Interactive quizzes.
- Real-time chat.
- Advanced learning analytics.
- Personalized learning plans.

## 10. References

- [Flutter Documentation](https://docs.flutter.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Reference Video](https://www.youtube.com/watch?v=Z9aTi4lhK2M)

## 11. Author

- Project Name: E-Learning App
- Project Type: Cross-platform Learning Management Application
- Framework: Flutter
- Programming Language: Dart
- Database: Firebase Firestore

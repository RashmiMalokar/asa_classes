import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_shell.dart';
import 'screens/timetable_screen.dart';
import 'screens/tests_screen.dart';
import 'screens/assignments_screen.dart';
import 'screens/announcements_screen.dart';
import 'screens/attendance_screen.dart';
import 'screens/fees_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/learning_journey_screen.dart';
import 'screens/today_study_plan_screen.dart';
import 'screens/achievements_screen.dart';
import 'screens/focus_mode_screen.dart';
import 'screens/revision_cards_screen.dart';
import 'screens/batches_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const ASAClassesApp());
}

class ASAClassesApp extends StatelessWidget {
  const ASAClassesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ASA Classes',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeShell(),
        '/batches': (context) => const BatchesScreen(),
        '/timetable': (context) => const TimetableScreen(),
        '/tests': (context) => const TestsScreen(),
        '/assignments': (context) => const AssignmentsScreen(),
        '/announcements': (context) => const AnnouncementsScreen(),
        '/attendance': (context) => const AttendanceScreen(),
        '/fees': (context) => const FeesScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/learningJourney': (context) => const LearningJourneyScreen(),
        '/studyPlan': (context) => const TodayStudyPlanScreen(),
        '/achievements': (context) => const AchievementsScreen(),
        '/focusMode': (context) => const FocusModeScreen(),
        '/revision': (context) => const RevisionCardsScreen(),
      },
    );
  }
}

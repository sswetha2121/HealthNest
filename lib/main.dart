import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';

// 🌿 App Screens
import 'screens/language_selection_page.dart';
import 'screens/login_page.dart';
import 'screens/signup_page.dart';
import 'screens/home_page.dart';
import 'screens/remedies_page.dart';
import 'screens/nutrition_page.dart';
import 'screens/medicine_reminder_page.dart';
import 'screens/meditation_page.dart';
import 'screens/sleep_tips_page.dart';
import 'screens/detox_page.dart';
import 'screens/seasonal_tips_page.dart';
import 'screens/weight_management_page.dart';
import 'screens/hydration_tracker_page.dart';
import 'screens/symptom_tracker_page.dart';
import 'screens/quiz_page.dart';
import 'screens/articles_page.dart';
import 'screens/favorites_page.dart';
import 'screens/skincare_page.dart'; // 🌸 Skincare Page

// ✅ Notification Service (optional)
import 'screens/medicine_reminder_page.dart' show NotificationService;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // ✅ Initialize Firebase safely
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    // ✅ Initialize NotificationService (if available)
    await NotificationService.init();
    await NotificationService.requestPermissions();

    runApp(const HealthNestApp());
  } catch (e, stackTrace) {
    debugPrint("🔥 Firebase initialization error: $e");
    debugPrint(stackTrace.toString());
    runApp(const FirebaseErrorApp());
  }
}

class HealthNestApp extends StatelessWidget {
  const HealthNestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HealthNest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFE8F5E9),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.green.shade700,
          foregroundColor: Colors.white,
          elevation: 3,
          centerTitle: true,
          titleTextStyle: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: Colors.green,
          contentTextStyle: TextStyle(color: Colors.white),
        ),
      ),
      home: const SplashRouter(),
      routes: {
        '/languageSelection': (context) => const LanguageSelectionPage(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/home': (context) => const HomePage(
          userName: 'Guest',
          language: 'English',
        ),
        '/remedies': (context) => const RemediesPage(showTelugu: false),
        '/nutrition': (context) => const NutritionPage(showTelugu: false),
        '/medicineReminder': (context) => const MedicineReminderPage(),
        '/meditation': (context) => const MeditationPage(),
        '/sleepTips': (context) => const SleepTipsPage(),
        '/detox': (context) => const DetoxPage(),
        '/seasonalTips': (context) =>
        const SeasonalTipsPage(selectedDosha: 'Vata'),
        '/weightManagement': (context) => const WeightManagementPage(),
        '/hydrationTracker': (context) => const HydrationTrackerPage(),
        '/symptomTracker': (context) => const SymptomTrackerPage(),
        '/quiz': (context) => const QuizPage(),
        '/articles': (context) => const ArticlesPage(),
        '/favorites': (context) => const FavoritesPage(),
        '/skincare': (context) => const SkincarePage(),
      },
    );
  }
}

/// 🌿 SplashRouter – Routes user based on Firebase login state
class SplashRouter extends StatelessWidget {
  const SplashRouter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // 🕒 Waiting for Firebase
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.green),
            );
          }

          // ❌ Firebase connection error
          if (snapshot.hasError) {
            return const Center(
              child: Text(
                "⚠️ Error connecting to Firebase",
                style: TextStyle(color: Colors.red, fontSize: 18),
              ),
            );
          }

          // ✅ Logged in → Go to HomePage
          if (snapshot.hasData) {
            final user = snapshot.data!;
            return HomePage(
              userName: user.email?.split('@').first ?? 'User',
              language: 'English',
            );
          }

          // 🚪 Not logged in → Go to Login Page
          return const LoginPage();
        },
      ),
    );
  }
}

/// 🔥 Fallback app if Firebase initialization fails
class FirebaseErrorApp extends StatelessWidget {
  const FirebaseErrorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text(
            "⚠️ Failed to connect to Firebase. Please restart the app.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.red, fontSize: 18),
          ),
        ),
      ),
    );
  }
}

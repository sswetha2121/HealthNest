import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Import all screens
import 'login_page.dart';
import 'remedies_page.dart';
import 'nutrition_page.dart';
import 'medicine_reminder_page.dart';
import 'meditation_page.dart';
import 'sleep_tips_page.dart';
import 'detox_page.dart';
import 'seasonal_tips_page.dart';
import 'weight_management_page.dart';
import 'hydration_tracker_page.dart';
import 'symptom_tracker_page.dart';
import 'dosh_quiz_page.dart';
import 'articles_page.dart';
import 'favorites_page.dart';
import 'weekly_meal_plan_page.dart';
import 'skincare_page.dart'; // 🌸 Added Skincare Page import

class HomePage extends StatefulWidget {
  final String userName;
  final String language;

  const HomePage({
    super.key,
    required this.userName,
    required this.language,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  String selectedDosha = 'Vata';
  late final bool showTelugu;
  late final List<Map<String, dynamic>> dashboardScreens;

  @override
  void initState() {
    super.initState();
    showTelugu = widget.language.toLowerCase() == 'telugu';

    dashboardScreens = [
      {
        'title': showTelugu ? 'చికిత్సలు' : 'Remedies',
        'icon': Icons.healing_outlined,
        'page': RemediesPage(showTelugu: showTelugu),
      },
      {
        'title': showTelugu ? 'ఆహారం' : 'Nutrition',
        'icon': Icons.restaurant_menu_outlined,
        'page': NutritionPage(showTelugu: showTelugu),
      },
      {
        'title': showTelugu ? 'వారాంత భోజన ప్రణాళిక' : 'Weekly Meal Plan',
        'icon': Icons.calendar_month_outlined,
        'page': WeeklyMealPlanPage(showTelugu: showTelugu),
      },
      {
        'title': showTelugu ? 'స్మరణికలు' : 'Reminders',
        'icon': Icons.alarm_add_outlined,
        'page': const MedicineReminderPage(),
      },
      {
        'title': showTelugu ? 'ధ్యానం' : 'Meditation',
        'icon': Icons.self_improvement_outlined,
        'page': const MeditationPage(),
      },
      {
        'title': showTelugu ? 'నిద్ర సూచనలు' : 'Sleep Tips',
        'icon': Icons.bedtime_outlined,
        'page': const SleepTipsPage(),
      },
      {
        'title': showTelugu ? 'డిటాక్స్' : 'Detox',
        'icon': Icons.local_drink_outlined,
        'page': const DetoxPage(),
      },
      {
        'title': showTelugu ? 'కాలానుగుణ సూచనలు' : 'Seasonal Tips',
        'icon': Icons.wb_sunny_outlined,
        'page': SeasonalTipsPage(selectedDosha: selectedDosha),
      },
      {
        'title': showTelugu ? 'బరువు నిర్వహణ' : 'Weight Management',
        'icon': Icons.fitness_center_outlined,
        'page': const WeightManagementPage(),
      },
      {
        'title': showTelugu ? 'జలం ట్రాకర్' : 'Hydration Tracker',
        'icon': Icons.water_drop_outlined,
        'page': const HydrationTrackerPage(),
      },
      {
        'title': showTelugu ? 'లక్షణాలు ట్రాకర్' : 'Symptom Tracker',
        'icon': Icons.medical_information_outlined,
        'page': const SymptomTrackerPage(),
      },
      {
        'title': showTelugu ? 'దోష క్విజ్' : 'Dosha Quiz',
        'icon': Icons.quiz_outlined,
        'page': DoshaQuizPage(
          onDoshaSelected: (dosha) {
            setState(() {
              selectedDosha = dosha;
              dashboardScreens[7]['page'] =
                  SeasonalTipsPage(selectedDosha: selectedDosha);
            });
          },
        ),
      },
      {
        'title': showTelugu ? 'చర్మ సంరక్షణ' : 'Skincare Remedies',
        'icon': Icons.spa_outlined,
        'page': const SkincarePage(),
      },
      {
        'title': showTelugu ? 'ఆర్టికల్స్' : 'Articles',
        'icon': Icons.article_outlined,
        'page': const ArticlesPage(),
      },
    ];
  }

  /// ✅ Logout function
  Future<void> _logout(BuildContext context) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Logout"),
          ),
        ],
      ),
    );

    if (shouldLogout == true) {
      await FirebaseAuth.instance.signOut();
      if (context.mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
              (route) => false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryGreen = Colors.green.shade700;

    // Three tabs: Dashboard, Favorites, Profile
    final List<Widget> tabs = [
      _buildDashboard(primaryGreen),
      const FavoritesPage(),
      _buildProfileTab(primaryGreen),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _selectedIndex == 0
              ? "HealthNest 🌿"
              : _selectedIndex == 1
              ? "Favorites ❤️"
              : "Profile 👤",
        ),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: tabs[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: Colors.green.shade800,
        unselectedItemColor: Colors.grey.shade600,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border_outlined), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  // 🌿 Dashboard Grid
  Widget _buildDashboard(Color primaryGreen) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFC8E6C9),
            Color(0xFFA5D6A7),
            Color(0xFF81C784),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(primaryGreen),
            const SizedBox(height: 10),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 1.05,
                ),
                itemCount: dashboardScreens.length,
                itemBuilder: (context, index) {
                  final screen = dashboardScreens[index];
                  return _buildDashboardCard(screen, primaryGreen);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🌸 Profile Tab with Logout
  Widget _buildProfileTab(Color primaryGreen) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, size: 50, color: Colors.green),
          ),
          const SizedBox(height: 12),
          Text(
            widget.userName,
            style: TextStyle(
              color: primaryGreen,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Logged in with Firebase",
            style: TextStyle(color: Colors.grey.shade700),
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout),
            label: const Text("Logout"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade600,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🌿 Header
  Widget _buildHeader(Color primaryGreen) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, color: primaryGreen, size: 34),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  showTelugu
                      ? 'స్వాగతం, ${widget.userName}!'
                      : 'Welcome, ${widget.userName}!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: primaryGreen,
                  ),
                ),
                Text(
                  showTelugu
                      ? 'మీ ఆరోగ్య యాత్రను కొనసాగించండి 🌿'
                      : 'Continue your wellness journey 🌿',
                  style: TextStyle(
                    color: Colors.green.shade800,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🌸 Dashboard Card
  Widget _buildDashboardCard(Map<String, dynamic> screen, Color primaryGreen) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => screen['page']),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white.withOpacity(0.85),
          boxShadow: [
            BoxShadow(
              color: Colors.green.withOpacity(0.25),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
          border: Border.all(color: Colors.green.shade100, width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.green.shade100,
              child: Icon(
                screen['icon'],
                color: primaryGreen,
                size: 32,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              screen['title'],
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.green.shade900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

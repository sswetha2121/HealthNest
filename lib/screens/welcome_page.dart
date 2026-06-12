import 'package:flutter/material.dart';
import 'home_page.dart';

class WelcomePage extends StatelessWidget {
  final String userName;
  final String language;

  const WelcomePage({
    super.key,
    required this.userName,
    required this.language,
  });

  @override
  Widget build(BuildContext context) {
    final bool showTelugu = language.toLowerCase() == 'telugu';

    return Scaffold(
      backgroundColor: Colors.green.shade50,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.eco, color: Colors.green.shade700, size: 90),
              const SizedBox(height: 20),
              Text(
                showTelugu
                    ? 'స్వాగతం, $userName!'
                    : 'Welcome, $userName!',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade900,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Text(
                showTelugu
                    ? 'మీ ఆరోగ్య ప్రయాణం ప్రారంభించండి 🌿'
                    : 'Start your wellness journey 🌿',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.green.shade700,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HomePage(
                        userName: userName,
                        language: language,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(220, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.arrow_forward_rounded, size: 24),
                label: Text(
                  showTelugu ? 'ప్రారంభించండి' : 'Start Your Journey',
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:njureel/feature/onboarding/view/onboardingScreen.dart';
import 'package:njureel/feature/onboarding/widgets/onboardingpage.dart';

class Home_page extends StatelessWidget {
  const Home_page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Center(
                  child: Column(
                    children: [
                      OnboardingPage(  onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const OnboardingScreen(),
                            ),
                          );
                        },)
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

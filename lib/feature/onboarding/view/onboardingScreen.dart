import 'package:flutter/material.dart';
import 'package:njureel/feature/onboarding/widgets/onboardingpage1.dart';
import 'package:njureel/feature/onboarding/widgets/onboardingpage2.dart';
import 'package:njureel/feature/onboarding/widgets/onboardingpage3.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        children: [
          OnboardingPage1(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const OnboardingScreen(),
                ),
              );
            },
          ),
          OnboardingPage2(  onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const OnboardingScreen(),
                            ),
                          );
                        },),
      OnbordingPage3( onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const OnboardingScreen(),
                ),
              );
            },)
        ],
      ),
    );
  }
}

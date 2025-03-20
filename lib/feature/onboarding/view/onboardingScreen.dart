import 'package:flutter/material.dart';
import 'package:njureel/feature/onboarding/widgets/onboardingpage1.dart';
import 'package:njureel/feature/onboarding/widgets/onboardingpage2.dart';
import 'package:njureel/feature/onboarding/widgets/onboardingpage3.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return 
      PageView(
        children: [
          OnboardingPage1(
            onTap: () {
              Navigator.pushReplacement(
                context,
                // ignore: inference_failure_on_instance_creation
                MaterialPageRoute(
                  builder: (context) => const OnboardingScreen(),
                ),
              );
            },
          ),
          OnboardingPage2(
            onTap: () {
              Navigator.pushReplacement(
                context,
                // ignore: inference_failure_on_instance_creation
                MaterialPageRoute(
                  builder: (context) => const OnboardingScreen(),
                ),
              );
            },
          ),
          OnbordingPage3(
            onTap: () {
              Navigator.pushReplacement(
                context,
                // ignore: inference_failure_on_instance_creation
                MaterialPageRoute(
                  builder: (context) => const OnboardingScreen(),
                ),
              );
            },
          )
        ],
      );
    
  }
}

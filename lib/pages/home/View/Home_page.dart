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
            child: Padding(
              padding: const EdgeInsets.only(right: 20, left: 20),
              child: Center(
                child: Column(
                  children: [
                    OnboardingPage(  onTap: () {
                        Navigator.push(
                          context,
                          // ignore: inference_failure_on_instance_creation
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
        ],
      ),
    );
  }
}

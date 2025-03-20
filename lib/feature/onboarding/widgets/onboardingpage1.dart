import 'package:flutter/material.dart';
import 'package:njureel/feature/onboarding/view/onboardingScreen.dart';
import 'package:njureel/feature/onboarding/widgets/onboardingpage2.dart';
import 'package:njureel/gen/assets.gen.dart';

class OnboardingPage1 extends StatelessWidget {
  const OnboardingPage1({required this.onTap, super.key});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FittedBox(
          child: Padding(
        padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 60),
                  child: Image.asset(
                    Assets.image.illustration1.path,
                    height: 300,
                  ),
                ),
                Container(
                  width: 330,
                  height: 380,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 75,
                            height: 75,
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(50),
                            ),
                          ),
                          Positioned(
                            bottom: 50,
                            child: Container(
                              width: 75,
                              height: 75,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Colors.blue, width: 3),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: GestureDetector(
                                child: const Icon(
                                  Icons.arrow_forward,
                                  color: Colors.blue,
                                  size: 30,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Text(
                        "Trouver votre médecin en ligne",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 40),
                      const Text(
                        "Trouver un médecin qui prendra en charge au mieux votre santé et votre alarme médicale",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w200,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      // Pagination
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          4,
                          (index) => Container(
                            margin:
                                const EdgeInsets.only(right: 15, top: 30, bottom: 30),
                            width: 10,
                            height: 4,
                            decoration: BoxDecoration(
                              color: index == 0 ? Colors.blue : Colors.white,
                              shape: BoxShape.rectangle,
                            ),
                          ),
                        ),
                      ),
                      // Button
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            // ignore: inference_failure_on_instance_creation
                            MaterialPageRoute(
                              builder: (context) => OnboardingPage2(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    // ignore: inference_failure_on_instance_creation
                                    MaterialPageRoute(
                                      builder: (context) => const OnboardingScreen(),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                        child: const Text(
                          "Passer",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
    );
    
  }
}

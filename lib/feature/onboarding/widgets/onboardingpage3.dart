import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/pages/login/view/login_Page.dart';
import 'package:njureel/pages/signUP/view/SignUp_Page.dart';

class OnbordingPage3 extends StatelessWidget {
  const OnbordingPage3({super.key, required Null Function() onTap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              children: [
                Image.asset(Assets.image.illustration3.path,
                      height: 300,
                    ),
                Column(
                  children: [
                    const Text(
                      "laisse-toi entrer",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20, bottom: 15),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(color: Colors.grey, width: 1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.facebook, size: 35, color: Colors.blue),
                            SizedBox(height: 10),
                            SizedBox(width: 55),
                            Padding(
                              padding: EdgeInsets.only(top: 12, bottom: 12),
                              child: Text(
                                "Continuer avec Facebook",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(color: Colors.grey, width: 1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Image.asset(
                              Assets.image.google.path,
                              width: 35,
                            ),
                            const SizedBox(height: 10),
                            const SizedBox(width: 55),
                            Padding(
                              padding: EdgeInsets.only(top: 12, bottom: 12),
                              child: const Text(
                                "Continuer avec Google",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(color: Colors.grey, width: 1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.apple, size: 35, color: Colors.black),
                            SizedBox(height: 10),
                            SizedBox(width: 55),
                            Padding(
                              padding: EdgeInsets.only(top: 12, bottom: 12),
                              child: Text(
                                "Continuer avec Iphone",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Text("ou"),
                    ),
                    Container(
                      width: 330,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Login_Page(),
                              ),
                            );
                          },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 30, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text(
                          'Se connecter',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20, top: 20),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "Vous n'avez pas de compte? ",
                            style: TextStyle(fontSize: 16, color: Colors.black),
                          ),
                          GestureDetector(
                           onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SignUp_Page(),
                              ),
                            );
                          },
                            child: const Text(
                              "S'inscrire",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.blue, 
                                decoration:
                                    TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ));
  }
}

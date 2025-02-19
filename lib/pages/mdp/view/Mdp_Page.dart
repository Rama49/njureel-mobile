import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/pages/login/view/login_Page.dart';
import 'package:njureel/reutilisable/view/View.dart';

class Mdp_Page extends StatelessWidget {
  const Mdp_Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          context.l10n.mdpTexte,
          style: const TextStyle(fontSize: 20, color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Center(
                child: Image.asset(
                  Assets.image.cle.path,
                  height: 200,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                  "sélectionnez les détails de Confael que nous devons utiliser pour réinitialiser votre mot de passe"),
              const SizedBox(height: 30),
              Row(
                children: [
                  Image.asset(Assets.image.icon.path),
                  Column(
                    children: [
                      Text("Vai message"),
                      Text("+221 77 622 65 93"),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 45, bottom: 45),
                child: Card(
                  color: Colors.blue,
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(color: Colors.blue, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Row(
                      children: [
                        Row(
                          children: [
                            ClipOval(
                              child: Container(
                                color: Colors.white,
                                child: Padding(
                                  padding: const EdgeInsets.all(18),
                                  child: Image.asset(Assets.image.icon.path),
                                )),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 30, bottom: 30),
                              child: const Column(
                                children: [
                                  Text("Vai Email",
                                      style: TextStyle(color: Colors.white)),
                                  Padding(
                                    padding: EdgeInsets.only(left: 20),
                                    child: Text("njureel@gmail.com",
                                        style: TextStyle(color: Colors.white)),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
                ButtonReutilisable(
          text: "Envoyer",
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const Login_Page()),
            );
          },
          backgroundColor: Colors.blue,
          textColor: Colors.white,
          borderRadius: 25,
        ),
            ],
          ),
        ),
      ),
    );
  }
}

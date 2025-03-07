import 'package:flutter/material.dart';
import 'package:njureel/feature/cardIcon/CardIcon.dart';
import 'package:njureel/feature/cardPhoto1/CardPhoto1.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/pages/welcome/view/Welcome.dart';
import 'package:njureel/pages/welcome/widget/navbar.dart';
import 'package:njureel/reutilisable/doctorCard/DoctorCard.dart';
import 'package:njureel/reutilisable/entete/Entete.dart';

class Favoris extends StatelessWidget {
  const Favoris({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              EnteteReutilisable(
                icon: Icon(
                  Icons.arrow_back,
                ),
                texte: context.l10n.favoris,
                params: Icon(Icons.settings, color: Colors.transparent),
                option1: '',
                option2: '',
                option3: '',
                option4: '',
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CardIcon(),
                  SizedBox(width: 5),
                  CardIcon(),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CardIcon(),
                  SizedBox(width: 5),
                  CardIcon(),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 90,
        child: GNavBar(
          onTabChange: (index) {
            if (index == 0) {
              // Par exemple, si c'est le premier onglet
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Welcome(), // Navigue vers Welcome
                ),
              );
            }
          },
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/reutilisable/doctorCard/DoctorCard.dart';
import 'package:njureel/reutilisable/entete/Entete.dart';

class Cardiologist extends StatelessWidget {
  const Cardiologist({super.key});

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
              texte: context.l10n.cardiologie,
              params: Icon(Icons.more_vert),
              option1: 'menu1',
              option2: 'menu2',
              option3: 'menu3',
              option4: 'menu4',
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.l10n.showing,
                  style: TextStyle(fontSize: 17),
                ),
                Row(
                  children: [
                    Icon(
                      Icons.settings,
                      color: Colors.blue,
                    ),
                    Icon(
                      Icons.settings,
                      color: Colors.grey,
                    )
                  ],
                )
              ],
            ),
            SizedBox(height: 15),
            Doctorcard(),
            SizedBox(height: 20),
            Doctorcard(),
            SizedBox(height: 20),
            Doctorcard(),
            SizedBox(height: 20),
            Doctorcard(),
            SizedBox(height: 20),
            Doctorcard(),
            SizedBox(height: 20),
            Doctorcard(),
            SizedBox(height: 20),
            Doctorcard(),
            SizedBox(height: 20),
            Doctorcard(),
            SizedBox(height: 20),
            Doctorcard(),
            SizedBox(height: 20),
            Doctorcard(),
            SizedBox(height: 20),
            Doctorcard(),
            SizedBox(height: 20),
            Doctorcard(),
            SizedBox(height: 20),
            Doctorcard(),
            SizedBox(height: 20),
            Doctorcard(),
            SizedBox(height: 20),
            Doctorcard(),
            SizedBox(height: 20),
          ],
        ),
      ),
    ));
  }
}

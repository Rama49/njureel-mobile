import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/reutilisable/cardReutilisable/CardReutilisable.dart';
import 'package:njureel/reutilisable/entete/Entete.dart';

class Service extends StatelessWidget {
  const Service({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          EnteteReutilisable(
            icon: Icon(
              Icons.arrow_back,
            ),
            texte: context.l10n.service,
            params: Icon(Icons.more_vert),
            option1: 'menu1',
            option2: 'menu2',
            option3: 'menu3',
            option4: 'menu4',
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 160,
                height: 110,
                child: CardReutilisable(
                    texto: context.l10n.doctor,
                    imagePath: Assets.image.vector.path),
              ),
              Container(
                width: 160,
                height: 110,
                child: CardReutilisable(
                    texto: context.l10n.pharmacie,
                    imagePath: Assets.image.medicament.path),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
                        mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Container(
                width: 160,
                height: 110,
                child: CardReutilisable(
                    texto: context.l10n.hospital,
                    imagePath: Assets.image.plus.path),
              ),
              Container(
                width: 160,
                height: 110,
                child: CardReutilisable(
                    texto: context.l10n.reminder,
                    imagePath: Assets.image.horloge.path),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
                        mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Container(
                width: 160,
                height: 110,
                child: CardReutilisable(
                    texto: context.l10n.oxygen,
                    imagePath: Assets.image.oxygen.path),
              ),
              Container(
                width: 160,
                height: 110,
                child: CardReutilisable(
                    texto: context.l10n.ambulance,
                    imagePath: Assets.image.ambulance.path),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
                        mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Container(
                width: 160,
                height: 110,
                child: CardReutilisable(
                    texto: context.l10n.upcoming,
                    imagePath: Assets.image.plusbleu.path),
              ),
               Container(
                width: 160,
                height: 110,
              
              ),
            ],
          ),
        ],
      ),
    ));
  }
}

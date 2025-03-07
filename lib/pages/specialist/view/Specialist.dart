import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/reutilisable/cardReutilisable/CardReutilisable.dart';
import 'package:njureel/reutilisable/entete/Entete.dart';

class Specialist extends StatelessWidget {
  const Specialist({super.key});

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
            texte: context.l10n.specialist,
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
                    texto: context.l10n.cardiologie,
                    imagePath: Assets.image.vector.path),
              ),
              Container(
                width: 160,
                height: 110,
                child: CardReutilisable(
                    texto: context.l10n.endocrinologist,
                    imagePath: Assets.image.endocrinology.path),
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
                    texto: context.l10n.nephrologist,
                    imagePath: Assets.image.kidney.path),
              ),
              Container(
                width: 160,
                height: 110,
                child: CardReutilisable(
                    texto: context.l10n.neurologist,
                    imagePath: Assets.image.neurologist.path),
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
                    texto: context.l10n.radiologist,
                    imagePath: Assets.image.radiologist.path),
              ),
              Container(
                width: 160,
                height: 110,
                child: CardReutilisable(
                    texto: context.l10n.pathologi,
                    imagePath: Assets.image.pathologist.path),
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
                    texto: context.l10n.dermatologist,
                    imagePath: Assets.image.spots.path),
              ),
              Container(
                width: 160,
                height: 110,
                child: CardReutilisable(
                    texto: context.l10n.thyroid,
                    imagePath: Assets.image.thyroid.path),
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
                    texto: context.l10n.oncologist,
                    imagePath: Assets.image.oncologist.path),
              ),
              Container(
                width: 160,
                height: 110,
                child: CardReutilisable(
                    texto: context.l10n.liver,
                    imagePath: Assets.image.liver.path),
              ),
            ],
          ),
        ],
      ),
    ));
  }
}

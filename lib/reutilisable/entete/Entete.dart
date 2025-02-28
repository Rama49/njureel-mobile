import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/l10n/l10n.dart';

class EnteteReutilisable extends StatelessWidget {
  final Icon icon;
  final String texte;
  final Icon params;
  final String option1;
  final String option2;
  final String option3;
  final String option4;


  const EnteteReutilisable({
    required this.icon,
    required this.texte,
    required this.params,
        required this.option1,
    required this.option2,
    required this.option3,
    required this.option4,

    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40, bottom: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: icon,
          ),
          Text(
            texte,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          PopupMenuButton<int>(
            icon: params,
            itemBuilder: (BuildContext context) => <PopupMenuEntry<int>>[
              PopupMenuItem<int>(
                value: 1,
                child: Text(option1),
              ),
              PopupMenuItem<int>(
                value: 2,
                child:  Text(option2),
              ),
              PopupMenuItem<int>(
                value: 2,
                child:  Text(option3), // Option supplémentaire
              ),
              PopupMenuItem<int>(
                value: 2,
                child:  Text(option4), // Option supplémentaire
              ),
            ],
          ),
        ],
      ),
    );
  }
}

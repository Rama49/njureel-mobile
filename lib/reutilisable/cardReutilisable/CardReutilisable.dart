import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart'; // Assurez-vous que votre asset est bien importé.

class CardReutilisable extends StatefulWidget {
  final String texto; // Le texte personnalisé
  final String imagePath; // Le chemin de l'image à afficher

  const CardReutilisable({
    Key? key,
    required this.texto, // Le texte à afficher
    required this.imagePath, // Le chemin de l'image
  }) : super(key: key);

  @override
  _CardReutilisableState createState() => _CardReutilisableState();
}

class _CardReutilisableState extends State<CardReutilisable> {
  bool _isSelected = false; // Gère l'état de sélection localement

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isSelected = !_isSelected; // Inverse l'état lors d'un clic
        });
      },
      child: Card(
        color: _isSelected ? Colors.blue : Colors.white, // Couleur de fond
        child: Container(
          width: 72,
          height: 70,
          child: Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Image.asset(
                      widget.imagePath, 
                    ),
                    Text(
                      widget.texto, 
                      style: TextStyle(
                        color: _isSelected ? Colors.white : Colors.black, 
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

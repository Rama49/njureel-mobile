import 'package:flutter/material.dart';

class CardReutilisable extends StatefulWidget { // Le chemin de l'image à afficher

  const CardReutilisable({
    super.key,
    // ignore: always_put_required_named_parameters_first
    required this.texto, 
    // ignore: always_put_required_named_parameters_first
    required this.imagePath, 
  });
  final String texto; 
  final String imagePath;

  @override
  // ignore: library_private_types_in_public_api
  _CardReutilisableState createState() => _CardReutilisableState();
}

class _CardReutilisableState extends State<CardReutilisable> {
  bool _isSelected = false; 

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isSelected = !_isSelected; 
        });
      },
      child: Card(
        color: _isSelected ? Colors.blue : Colors.white, 
        child: SizedBox(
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

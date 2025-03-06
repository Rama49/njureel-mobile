import 'package:flutter/material.dart';

class Horloge extends StatefulWidget {
  final String texto; 

  const Horloge({
    Key? key,
    required this.texto,
  }) : super(key: key);

  @override
  _HorlogeState createState() => _HorlogeState();
}

class _HorlogeState extends State<Horloge> {
  bool _isSelected = false; 

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isSelected = !_isSelected; 
        });
      },
      child: Container(
        height: 46,
        child: Card(
          color: _isSelected ? Colors.blue : Colors.white, 
          child: Padding(
            padding: const EdgeInsets.all(12.5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Text(
                      widget.texto, 
                      style: TextStyle(
                        color: _isSelected ? Colors.white : Colors.black, // Couleur du texte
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

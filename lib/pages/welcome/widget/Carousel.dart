import 'package:flutter/material.dart';

class Carousel extends StatefulWidget {
  final String texto; 
  final String imagePath;

  const Carousel({
    Key? key,
    required this.texto,
    required this.imagePath, 
  }) : super(key: key);

  @override
  _CarouselState createState() => _CarouselState();
}

class _CarouselState extends State<Carousel> {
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
        child: Padding(
          padding: const EdgeInsets.all(12.5),
          child: Row(
            children: [
              Row(
                children: [
                  Image.asset(
                    widget.imagePath, 
                    color: _isSelected ? Colors.white : Colors.black, // Couleur de l'icône
                  ),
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
    );
  }
}

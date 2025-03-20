import 'package:flutter/material.dart';

class Recherche extends StatelessWidget {
  const Recherche({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Rechercher...',
          hintStyle: TextStyle(color: Colors.grey.shade600),
          filled: true,
          fillColor: Colors.grey.shade200,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24.0),
            borderSide: BorderSide.none,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: Colors.grey.shade600,
          ),
          suffixIcon: IconButton(
            icon: Icon(
              Icons.mic,
              color: Colors.grey.shade600,
            ),
            onPressed: () {
              // Action à exécuter lors de l'appui sur le micro
              print("Icône micro appuyée");
            },
          ),
        ),
      ),
    );
  }
}

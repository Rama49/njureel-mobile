import 'package:flutter/material.dart';
import 'package:njureel/feature/cardPhoto1/CardPhoto1.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/pages/favoris/Favoris.dart';
import 'package:njureel/reutilisable/entete/Entete.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        
              EnteteReutilisable(
                icon: Icon(
                  Icons.arrow_back,
                ),
                texte: context.l10n.search,
                params: Icon(Icons.more_vert),
                option1: 'menu1',
                option2: 'menu2',
                option3: 'menu3',
                option4: 'menu4',
              ),
            
        Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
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
      )
    ,Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      CardPhoto1(),
            CardPhoto1(),

    ],),
    Row(
            mainAxisAlignment: MainAxisAlignment.center,

      children: [
      CardPhoto1(),
            CardPhoto1(),

    ],)
      ],),
    );
  }
}
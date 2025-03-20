import 'package:flutter/material.dart';
import 'package:njureel/feature/cardIcon/CardIcon.dart';
import 'package:njureel/feature/paremsProfil/ParamsProfil.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/pages/service/view/Service.dart';
import 'package:njureel/pages/welcome/view/Welcome.dart';
import 'package:njureel/pages/welcome/widget/navbar.dart';
import 'package:njureel/reutilisable/entete/Entete.dart';

class Favoris extends StatefulWidget {
  const Favoris({super.key});

  @override
  State<Favoris> createState() => _FavorisState();
}

class _FavorisState extends State<Favoris> {
  final PageController _pageController = PageController();
  int _currentIndex = 1;

  final List<Widget> _pages = [
    const Welcome(),
    const Favoris(),
    const Service(),
    const Paramsprofil()
  ];

  void _onTabChange(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:PageView(
  controller: _pageController,
  onPageChanged: (index) {
    setState(() {
      _currentIndex = index;
    });
  },
  children: [
  
    // First Page (can be multiple pages inside the list of children)
  SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              EnteteReutilisable(
                icon: Icon(
                  Icons.arrow_back,
                ),
                texte: context.l10n.favoris,
                params: Icon(Icons.settings, color: Colors.transparent),
                option1: '',
                option2: '',
                option3: '',
                option4: '',
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CardIcon(),
                  SizedBox(width: 5),
                  CardIcon(),
                ],
              ),
              SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CardIcon(),
                  SizedBox(width: 5),
                  CardIcon(),
                ],
              ),
            ],
          ),
        ),
      ),

  ],
),
      bottomNavigationBar: SizedBox(
        height: 90,
        child:GNavBar(
          selectedIndex: _currentIndex,
          onTabChange: _onTabChange,
        ),  ),
    
    );
  }
}

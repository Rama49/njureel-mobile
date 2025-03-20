import 'package:flutter/material.dart';
import 'package:njureel/feature/chat/Chat.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/pages/cardiologist/view/Cardiologist.dart';
import 'package:njureel/pages/cardiologist1/bloc/view/Cardiologist1.dart';
import 'package:njureel/pages/favoris/Favoris.dart';
import 'package:njureel/pages/service/view/Service.dart';
import 'package:njureel/pages/specialist/view/Specialist.dart';
import 'package:njureel/pages/video/Video.dart';
import 'package:njureel/pages/welcome/view/Welcome.dart';
import 'package:njureel/pages/welcome/widget/Acceuil.dart';
import 'package:njureel/pages/welcome/widget/navbar.dart';
import 'package:njureel/reutilisable/button/view/ButtonReutilisable.dart';
import 'package:njureel/reutilisable/entete/Entete.dart';


class Paramsprofil extends StatefulWidget {
  const Paramsprofil({super.key});

  @override
  State<Paramsprofil> createState() => _ParamsprofilState();
}

class _ParamsprofilState extends State<Paramsprofil> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const Acceuil(),
    const Specialist(),
    const Cardiologist(),
    const Cardiologist1(),
    const Service(),
  ];
  
                // final screenWidth = MediaQuery.of(context).size.width;

  void _onTabChange(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            EnteteReutilisable(
              icon: const Icon(Icons.arrow_back),
              texte: context.l10n.paramsProfil,
              params: const Icon(Icons.settings),
              option1: 'Menu1',
              option2: 'Menu2',
              option3: 'Menu3',
              option4: 'Menu14',
            ),
            ClipOval(
                child: Image.asset(
                    width: 100, Assets.image.person.path, fit: BoxFit.cover)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'Ramatoulaye Fall',
                  style: TextStyle(
                      // fontSize: screenWidth * 0.06,
                      fontSize: 17,
                      fontWeight: FontWeight.bold),
                ),
                const Icon(Icons.edit)
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Container(
                width: 220,
                height: 5,
                color: Colors.blue,
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 15),
              child: Text('60% Complete your profile'),
            ),
            Card(
              color: Colors.blue,
              child: Row(
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Ramatoulaye Fall',
                            style: TextStyle(
                                // fontSize: screenWidth * 0.05,
                                fontSize: 18,
                                color: Colors.white)),
                        const Text(
                          'You will get news after complete your profile',
                          style: TextStyle(color: Colors.white),
                        )
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: (){
                      // ignore: inference_failure_on_instance_creation
                      MaterialPageRoute(builder: (context) => const Welcome());
                    },
                    child:
                        // ignore: lines_longer_than_80_chars, use_colored_box
                        Container(
                      color: const Color.fromARGB(255, 234, 154, 79),
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        // ignore: lines_longer_than_80_chars
                        child: Text(
                          context.l10n.upgrade,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            const Card(
              color: Colors.white,
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Icon(
                      Icons.person,
                      color: Colors.blue,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(18),
                    child: Text('Profile'),
                  ),
                ],
              ),
            ),
            const Card(
              color: Colors.white,
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Icon(
                      Icons.apartment,
                      color: Colors.blue,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(18),
                    child: Text('My appointments'),
                  ),
                ],
              ),
            ),
            const Card(
              color: Colors.white,
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Icon(
                      Icons.track_changes,
                      color: Colors.blue,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(18),
                    child: Text('Tracking'),
                  ),
                ],
              ),
            ),
            const Card(
              color: Colors.white,
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Icon(
                      Icons.report,
                      color: Colors.blue,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(18),
                    child: Text('Prescription or report'),
                  ),
                ],
              ),
            ),
            const Card(
              color: Colors.white,
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Icon(
                      Icons.history,
                      color: Colors.blue,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(18),
                    child: Text('History'),
                  ),
                ],
              ),
            ),
            const Card(
              color: Colors.white,
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Icon(
                      Icons.contact_emergency,
                      color: Colors.blue,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(18),
                    child: Text('Contact us'),
                  ),
                ],
              ),
            ),
            ButtonReutilisable(
                text: context.l10n.logout,
                onPressed: () {
                  Navigator.push(
                    context,
                    // ignore: inference_failure_on_instance_creation
                    MaterialPageRoute(builder: (context) => const Video()),
                  );
                },
                // size: screenWidth * 0.06
                size: 17 
                )
          ],
        ),
      )),

      bottomNavigationBar: SizedBox(
        height: 90,
        child:  GNavBar(
          selectedIndex: _currentIndex,
          onTabChange: _onTabChange,
        ),
      ),

);
  }
}

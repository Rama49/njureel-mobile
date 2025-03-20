import 'package:flutter/material.dart';
import 'package:njureel/feature/paremsProfil/ParamsProfil.dart';
import 'package:njureel/feature/recherche/view/Recherche.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/pages/cardiologist/view/Cardiologist.dart';
import 'package:njureel/pages/cardiologist1/bloc/view/Cardiologist1.dart';
import 'package:njureel/pages/favoris/Favoris.dart';
import 'package:njureel/pages/service/view/Service.dart';
import 'package:njureel/pages/specialist/view/Specialist.dart';
import 'package:njureel/pages/welcome/widget/Acceuil.dart';
import 'package:njureel/pages/welcome/widget/Carousel.dart';
import 'package:njureel/pages/welcome/widget/navbar.dart';
import 'package:njureel/reutilisable/ButtonNavigation/ButtonNavigation.dart';
import 'package:njureel/reutilisable/cardPhoto/CardPhoto.dart';
import 'package:njureel/reutilisable/cardReutilisable/CardReutilisable.dart';
import 'package:njureel/reutilisable/rowCardPoto/RowCardPhoto.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const Welcome(),
    const Favoris(),
    const Service(),
    const Paramsprofil(),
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
      body:     SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 40, bottom: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(right: 10),
                              child: Icon(Icons.location_on),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      context.l10n.hello,
                                      style: const TextStyle(fontSize: 20),
                                    ),
                                    const SizedBox(width: 5),
                                    const Text(
                                      'Njureel',
                                      style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                                const Text(
                                  'Patient',
                                  style: TextStyle(fontSize: 15),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Image.asset(Assets.image.person.path),
                      ],
                    ),
                  ),
                  const Acceuil(),
                  const SizedBox(height: 30),
                  const Recherche(),
                  const SizedBox(height: 30),
                  Buttonnavigation(
                    leftText: context.l10n.specialist,
                    rightText: context.l10n.viewAll,
                    onRightTap: () {
                      Navigator.push(
                        context,
                        // ignore: inference_failure_on_instance_creation
                        MaterialPageRoute(
                          builder: (context) => const Specialist(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 15),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        CardPhoto(
                          imagePath: Assets.image.doctor1.path,
                          doctorName: 'Dr Sylla',
                          role: context.l10n.fonction,
                          fee: context.l10n.fee,
                          rating: '4.5',
                        ),
                        CardPhoto(
                          imagePath: Assets.image.doctor1.path,
                          doctorName: 'Dr Fall',
                          role: context.l10n.fonction,
                          fee: context.l10n.fee,
                          rating: '4.5',
                        ),
                        CardPhoto(
                          imagePath: Assets.image.doctor1.path,
                          doctorName: 'Dr Diagne',
                          role: context.l10n.fonction,
                          fee: context.l10n.fee,
                          rating: '4.5',
                        ),
                        CardPhoto(
                          imagePath: Assets.image.doctor1.path,
                          doctorName: 'Dr Ly',
                          role: context.l10n.fonction,
                          fee: context.l10n.fee,
                          rating: '4.5',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Buttonnavigation(
                    leftText: context.l10n.specialist,
                    rightText: context.l10n.viewAll,
                    onRightTap: () {
                      Navigator.push(
                        context,
                        // ignore: inference_failure_on_instance_creation
                        MaterialPageRoute(
                          builder: (context) => const Specialist(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Carousel(
                          texto: context.l10n.cardiologie,
                          imagePath: Assets.image.specialiste1.path),
                      Carousel(
                          texto: context.l10n.dentist,
                          imagePath: Assets.image.specialiste2.path),
                      Carousel(
                          texto: context.l10n.pathologi,
                          imagePath: Assets.image.specialiste3.path)
                    ],
                  ),
                  const SizedBox(height: 30),
                  Buttonnavigation(
                    leftText: context.l10n.service,
                    rightText: context.l10n.viewAll,
                    onRightTap: () {
                      Navigator.push(
                        context,
                        // ignore: inference_failure_on_instance_creation
                        MaterialPageRoute(
                          builder: (context) => const Service(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CardReutilisable(
                          texto: context.l10n.doctor,
                          imagePath: Assets.image.medecin.path),
                      CardReutilisable(
                          texto: context.l10n.pharmacie,
                          imagePath: Assets.image.pharmacie.path),
                      CardReutilisable(
                          texto: context.l10n.hospital,
                          imagePath: Assets.image.hospital.path),
                      CardReutilisable(
                          texto: context.l10n.more,
                          imagePath: Assets.image.more.path),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Buttonnavigation(
                    leftText: context.l10n.available,
                    rightText: context.l10n.viewAll,
                    onRightTap: () {
                      Navigator.push(
                        context,
                        // ignore: inference_failure_on_instance_creation
                        MaterialPageRoute(
                          builder: (context) => const Cardiologist1(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 15),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        CardPhoto(
                          imagePath: Assets.image.doctor1.path,
                          doctorName: 'Dr Sylla',
                          role: context.l10n.fonction,
                          fee: context.l10n.fee,
                          rating: '4.5',
                        ),
                        CardPhoto(
                          imagePath: Assets.image.doctor1.path,
                          doctorName: 'Dr Fall',
                          role: context.l10n.fonction,
                          fee: context.l10n.fee,
                          rating: '4.5',
                        ),
                        CardPhoto(
                          imagePath: Assets.image.doctor1.path,
                          doctorName: 'Dr Diagne',
                          role: context.l10n.fonction,
                          fee: context.l10n.fee,
                          rating: '4.5',
                        ),
                        CardPhoto(
                          imagePath: Assets.image.doctor1.path,
                          doctorName: 'Dr Ly',
                          role: context.l10n.fonction,
                          fee: context.l10n.fee,
                          rating: '4.5',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Buttonnavigation(
                    leftText: context.l10n.topDoctor,
                    rightText: context.l10n.viewAll,
                    onRightTap: () {
                      Navigator.push(
                        context,
                        // ignore: inference_failure_on_instance_creation
                        MaterialPageRoute(
                          builder: (context) => const Cardiologist(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 15),
                  Rowcardphoto(
                      color: const Color.fromARGB(255, 192, 248, 194),
                      imagePath: Assets.image.doctor1.path,
                      doctorName: 'Dr Ly',
                      role: context.l10n.fonction,
                      fee: context.l10n.online,
                      colore: const Color.fromARGB(255, 109, 76, 175),
                      rating: '(4.5)'),
                  const SizedBox(height: 20),
                  Rowcardphoto(
                      color: const Color.fromARGB(255, 253, 133, 126),
                      imagePath: Assets.image.doctor1.path,
                      doctorName: 'Dr Ly',
                      role: context.l10n.fonction,
                      fee: context.l10n.offline,
                      colore: Colors.red,
                      rating: '(4.5)'),
                  const SizedBox(height: 20),
                  Rowcardphoto(
                      color: const Color.fromARGB(255, 192, 248, 194),
                      imagePath: Assets.image.doctor1.path,
                      doctorName: 'Dr Ly',
                      role: context.l10n.fonction,
                      fee: context.l10n.online,
                      colore: Colors.red,
                      rating: '(4.5)'),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  
     
      bottomNavigationBar: SizedBox(
        height: 90,
        child: GNavBar(
          selectedIndex: _currentIndex,
          onTabChange: _onTabChange,
        ),
      ),
    );
  }
}

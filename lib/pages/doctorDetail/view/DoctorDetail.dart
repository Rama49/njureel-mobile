import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:njureel/feature/Horloge.dart';
import 'package:njureel/feature/Select.dart';
import 'package:njureel/feature/cardPhoto1/CardPhoto1.dart';
import 'package:njureel/feature/rangeSlider.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/pages/welcome/widget/Carousel.dart';
import 'package:njureel/reutilisable/button/view/ButtonReutilisable.dart';
import 'package:njureel/reutilisable/cardPhoto/CardPhoto.dart';

class DoctorDetail extends StatelessWidget {
  const DoctorDetail({super.key});

  @override
  Widget build(BuildContext context) {
    String imagePath = Assets.image.doctor1.path;

    return Card(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: const Color.fromARGB(255, 240, 235, 235),
            child: Image.asset(imagePath),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                  text: "Dr Diagne", fontSize: 22, fontWeight: FontWeight.bold),
              SizedBox(height: 15),
              const CustomText(
                text: "Dalal Jamm(gynecologue)",
                fontSize: 15,
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Image.asset(Assets.image.star.path),
                  CustomText(
                    text: "(4.5)",
                    fontSize: 15,
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        // backgroundColor: Colors.transparent,
                        builder: (context) {
                          return Stack(
                            children: [
                              // Effet de flou sur le fond
                              // BackdropFilter(
                              //   filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                              //   child: Container(
                              //     color: Colors.black.withOpacity(0.2),
                              //   ),
                              // ),
                              // L'image en haut, en dehors de la zone du contenu de la modale
                              Stack(
                                children: [
                                  Container(
                                    color: Colors.blue,
                                    child: Column(
                                      children: [
                                        Container(
                                          height: 250,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(imagePath),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Positioned(
                                    top: 0,
                                    left: 0,
                                    right: 0,
                                    child: Text(
                                      "Votre texte ici",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                              // Contenu de la modale
                              DraggableScrollableSheet(
                                initialChildSize: 0.8,
                                minChildSize: 0.8,
                                builder: (context, scrollController) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(20),
                                        topRight: Radius.circular(20),
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      child: Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 20),
                                            child: Row(
                                              children: [
                                                GestureDetector(
                                                    onTap: () {
                                                      Navigator.pop(context);
                                                    },
                                                    child: const Icon(
                                                        Icons.arrow_back)),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 120),
                                                  child: Text(
                                                    context.l10n.filter,
                                                    style: const TextStyle(
                                                      fontSize: 25,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              Container(
                                                width: 152,
                                                height: 50,
                                                child: ButtonReutilisable(
                                                  text: context.l10n.online,
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                ),
                                              ),
                                              SizedBox(width: 5),
                                              Container(
                                                width: 152,
                                                height: 50,
                                                child: ButtonReutilisable(
                                                  backgroundColor:
                                                      const Color.fromARGB(
                                                          255, 224, 224, 224),
                                                  text: context.l10n.offline,
                                                  textColor: Colors.black,
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          Expanded(
                                              child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              PriceRangeSlider(),
                                              Select(),
                                              SizedBox(height: 15),
                                              Text(context.l10n.schedules,
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 22)),
                                              Row(
                                                children: [
                                                  Container(
                                                      width: 100,
                                                      child: Horloge(
                                                        texto:
                                                            context.l10n.heure,
                                                      )),
                                                  SizedBox(width: 10),
                                                  Container(
                                                      width: 100,
                                                      child: Horloge(
                                                          texto: context
                                                              .l10n.heure1)),
                                                  SizedBox(width: 10),
                                                  Container(
                                                      width: 100,
                                                      child: Horloge(
                                                          texto: context
                                                              .l10n.heure2)),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  Container(
                                                      width: 100,
                                                      child: Horloge(
                                                          texto: context
                                                              .l10n.heure3)),
                                                  SizedBox(width: 10),
                                                  Container(
                                                      width: 100,
                                                      child: Horloge(
                                                          texto: context
                                                              .l10n.heure4)),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  Carousel(
                                                      texto: "3.0",
                                                      imagePath: Assets
                                                          .image.starNoir.path),
                                                  SizedBox(width: 10),
                                                  Carousel(
                                                      texto: "3.0",
                                                      imagePath: Assets
                                                          .image.starNoir.path),
                                                  SizedBox(width: 10),
                                                  Carousel(
                                                      texto: "3.0",
                                                      imagePath: Assets
                                                          .image.starNoir.path),
                                                  SizedBox(width: 10),
                                                  Carousel(
                                                      texto: "3.0",
                                                      imagePath: Assets
                                                          .image.starNoir.path),
                                                ],
                                              ),
                                              SizedBox(height: 20),
                                              ButtonReutilisable(
                                                height: 46,
                                                text: context.l10n.filter,
                                                onPressed: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            CardPhoto1()),
                                                  );
                                                },
                                              )
                                            ],
                                          )),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          );
                        },
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 210, 233, 251),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 0),
                    ),
                    child: Text(
                      "View Details",
                      style: TextStyle(fontSize: 18, color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

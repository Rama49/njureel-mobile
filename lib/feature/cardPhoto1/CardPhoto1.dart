import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:njureel/feature/Horloge.dart';
import 'package:njureel/feature/Select.dart';
import 'package:njureel/feature/rangeSlider.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/pages/search/Search.dart';
import 'package:njureel/pages/welcome/widget/Carousel.dart';
import 'package:njureel/reutilisable/button/view/ButtonReutilisable.dart';
import 'package:njureel/reutilisable/cardPhoto/CardPhoto.dart';

class CardPhoto1 extends StatelessWidget {
  const CardPhoto1({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Card(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 7),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(Assets.image.doctor1.path),
              CustomText(
                text: 'Dr.Gavin',
                fontSize: screenWidth * 0.05,
                fontWeight: FontWeight.bold,
              ),
              CustomText(text: context.l10n.neurologist),
              Row(
                children: [
                  Image.asset(Assets.image.star.path),
                  CustomText(text: '(4.9)', fontSize: screenWidth * 0.05),
                  Padding(
                    padding: const EdgeInsets.only(left: 27),
                    child: SizedBox(
                      child: ElevatedButton(
                        onPressed: () {
                          // ignore: inference_failure_on_function_invocation
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (context) {
                              return Stack(
                                children: [
                                  // Effet de flou sur le fond
                                  BackdropFilter(
                                    filter:
                                        ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                                    child: Container(
                                      color: Colors.black.withOpacity(0.2),
                                    ),
                                  ),
                                  // Contenu de la modale
                                  DraggableScrollableSheet(
                                    initialChildSize: 0.8,
                                    minChildSize: 0.8,
                                    maxChildSize: 1.0,
                                    builder: (context, scrollController) {
                                      return Container(
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(20),
                                            topRight: Radius.circular(20),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 20,),
                                          child: Column(
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 20,),
                                                child: Row(
                                                  children: [
                                                    GestureDetector(
                                                        onTap: () {
                                                          Navigator.pop(
                                                              context,);
                                                        },
                                                        child: const Icon(
                                                            Icons.arrow_back,),),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 120,),
                                                      child: Text(
                                                        context.l10n.filter,
                                                        style: TextStyle(
                                                          fontSize:
                                                              screenWidth *
                                                                  0.05,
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
                                                  SizedBox(
                                                    width: 152,
                                                    height: 50,
                                                    child: ButtonReutilisable(
                                                      text: context.l10n.online,
                                                      size: screenWidth * 0.05,
                                                      onPressed: () {
                                                        Navigator.pop(context);
                                                      },
                                                    ),
                                                  ),
                                                  const SizedBox(width: 5),
                                                  SizedBox(
                                                    width: 152,
                                                    height: 50,
                                                    child: ButtonReutilisable(
                                                      size: screenWidth * 0.05,
                                                      backgroundColor:
                                                          const Color.fromARGB(
                                                              255,
                                                              224,
                                                              224,
                                                              224,),
                                                      text:
                                                          context.l10n.offline,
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
                                                  const SizedBox(height: 15),
                                                  Text(context.l10n.schedules,
                                                      style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize:
                                                              screenWidth *
                                                                  0.05,),),
                                                  Row(
                                                    children: [
                                                      SizedBox(
                                                          width: 100,
                                                          child: Horloge(
                                                            texto: context
                                                                .l10n.heure,
                                                          ),),
                                                      const SizedBox(width: 10),
                                                      SizedBox(
                                                          width: 100,
                                                          child: Horloge(
                                                            texto: context
                                                                .l10n.heure1,
                                                          ),),
                                                      const SizedBox(width: 10),
                                                      SizedBox(
                                                          width: 100,
                                                          child: Horloge(
                                                              texto: context
                                                                  .l10n
                                                                  .heure2,),),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      SizedBox(
                                                          width: 100,
                                                          child: Horloge(
                                                              texto: context
                                                                  .l10n
                                                                  .heure3,),),
                                                      const SizedBox(width: 10),
                                                      SizedBox(
                                                          width: 100,
                                                          child: Horloge(
                                                              texto: context
                                                                  .l10n
                                                                  .heure4,),),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Carousel(
                                                          texto: '3.0',
                                                          imagePath: Assets
                                                              .image
                                                              .starNoir
                                                              .path,),
                                                      const SizedBox(width: 10),
                                                      Carousel(
                                                          texto: '3.0',
                                                          imagePath: Assets
                                                              .image
                                                              .starNoir
                                                              .path,),
                                                      const SizedBox(width: 10),
                                                      Carousel(
                                                          texto: '3.0',
                                                          imagePath: Assets
                                                              .image
                                                              .starNoir
                                                              .path,),
                                                      const SizedBox(width: 10),
                                                      Carousel(
                                                          texto: '3.0',
                                                          imagePath: Assets
                                                              .image
                                                              .starNoir
                                                              .path,),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 20),
                                                  ButtonReutilisable(
                                                    height: 46,
                                                    text: context.l10n.filter,
                                                    size: screenWidth * 0.05,
                                                    onPressed: () {
                                                      Navigator.push(
                                                        context,
                                                        // ignore: inference_failure_on_instance_creation
                                                        MaterialPageRoute(
                                                            builder:
                                                                (context) =>
                                                                    const Search(),),
                                                      );
                                                    },
                                                  ),
                                                ],
                                              ),),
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
                          backgroundColor:
                              const Color.fromARGB(255, 210, 233, 251),
                         
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Text(
                            'Voir',
                            style: TextStyle(
                                fontSize: screenWidth * 0.05,
                                color: Colors.blue,),
                          ),
                        ),
                      ),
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

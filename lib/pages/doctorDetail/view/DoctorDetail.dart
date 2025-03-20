
import 'package:flutter/material.dart';
import 'package:njureel/DateTime.dart';
import 'package:njureel/feature/Horloge.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/reutilisable/button/view/ButtonReutilisable.dart';
import 'package:njureel/reutilisable/cardPhoto/CardPhoto.dart';
import 'package:njureel/reutilisable/doctorCard/DoctorCard.dart';

class DoctorDetail extends StatelessWidget {
  const DoctorDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    String imagePath = Assets.image.doctor1.path;

    return Card(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ignore: use_colored_box
          Container(
            color: const Color.fromARGB(255, 240, 235, 235),
            child: Image.asset(imagePath),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomText(
                  text: 'Dr Diagne', fontSize: 22, fontWeight: FontWeight.bold,),
              const SizedBox(height: 15),
              const CustomText(
                text: 'Dalal Jamm(gynecologue)',
                fontSize: 15,
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Image.asset(Assets.image.star.path),
                  const CustomText(
                    text: '(4.5)',
                    fontSize: 15,
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // ignore: inference_failure_on_function_invocation
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        // backgroundColor: Colors.transparent,
                        builder: (context) {
                          return Stack(
                            children: [
                              // Image avec texte
                              Container(
                                height: 300,
                                child: Stack(
                                  children: [
                                    // Couleur de fond bleu
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors
                                            .blue, // Couleur de fond bleue
                                      ),
                                    ),
                                    // Image en superposition
                                    Padding(
                                      padding: const EdgeInsets.only(top: 20),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: AssetImage(imagePath),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Texte en haut
                                    Positioned(
                                        top: 20, // Décalage par rapport au haut
                                        left: 20,
                                        right: 20,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            GestureDetector(
                                                onTap: () {
                                                  Navigator.pop(context);
                                                },
                                                child: const Icon(
                                                  Icons.arrow_back,
                                                  color: Colors.white,
                                                )),
                                            Image.asset(
                                              Assets.image.Stroke.path,
                                              color: Colors.white,
                                            )
                                          ],
                                        )),
                                  ],
                                ),
                              ),
                              // Contenu de la modale
                              DraggableScrollableSheet(
                                initialChildSize: 0.7,
                                minChildSize: 0.7,
                                builder: (context, scrollController) {
                                  return Container(
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(40),
                                        topRight: Radius.circular(40),
                                      ),
                                    ),
                                    child: SingleChildScrollView(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20),
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Card(
                                                  color: Colors.white,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            16),
                                                    child: Image.asset(
                                                        Assets.image.call.path),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 15,
                                                      vertical: 5),
                                                  child: Card(
                                                    color: Colors.white,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              15),
                                                      child: Image.asset(Assets
                                                          .image.camera.path),
                                                    ),
                                                  ),
                                                ),
                                                Card(
                                                  color: Colors.white,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            15),
                                                    child: Image.asset(Assets
                                                        .image.massege.path),
                                                  ),
                                                )
                                              ],
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                const Text(
                                                  'Dr.Diagne',
                                                  style: TextStyle(
                                                      fontSize: 20,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Column(
                                                      children: [
                                                        Text(context
                                                            .l10n.neurologist),
                                                        Text("General Hospital")
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        Card(
                                                            color: Colors.white,
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(15),
                                                              child: Image
                                                                  .asset(Assets
                                                                      .image
                                                                      .etoileR
                                                                      .path),
                                                            )),
                                                        Column(
                                                          children: [
                                                            Text(
                                                              "4.5",
                                                              style: TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                            ),
                                                            Text("Rating")
                                                          ],
                                                        )
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                            Card(
                                              color: Colors.white,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 20,
                                                        vertical: 5),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Column(
                                                      children: [
                                                        const Text("Fees",
                                                            style: TextStyle(
                                                                fontSize: 25)),
                                                        Text(
                                                            context.l10n.heure1,
                                                            style: TextStyle(
                                                                fontSize: 25,
                                                                color: Colors
                                                                    .blue))
                                                      ],
                                                    ),
                                                    const Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text("Available time",
                                                            style: TextStyle(
                                                                fontSize: 20)),
                                                        Text("09:00-10:00",
                                                            style: TextStyle(
                                                                fontSize: 25,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold))
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),

                                            const Calendar(),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(context.l10n.schedules,
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 22)),
                                                Row(
                                                  children: [
                                                    SizedBox(
                                                        width: 100,
                                                        child: Horloge(
                                                          texto: context
                                                              .l10n.heure,
                                                        )),
                                                    const SizedBox(width: 5),
                                                    SizedBox(
                                                        width: 100,
                                                        child: Horloge(
                                                            texto: context
                                                                .l10n.heure1)),
                                                    const SizedBox(width: 10),
                                                    SizedBox(
                                                        width: 100,
                                                        child: Horloge(
                                                            texto: context
                                                                .l10n.heure2)),
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    SizedBox(
                                                        width: 100,
                                                        child: Horloge(
                                                          texto: context
                                                              .l10n.heure,
                                                        )),
                                                    const SizedBox(width: 10),
                                                    SizedBox(
                                                        width: 100,
                                                        child: Horloge(
                                                            texto: context
                                                                .l10n.heure1)),
                                                  ],
                                                ),
                                              ],
                                            ),

                                            ButtonReutilisable(
                                              size: screenWidth * 0.5,
                                              height: 45,
                                              text: context.l10n.apointement,
                                              onPressed: () {
                                                // ignore: inference_failure_on_function_invocation
                                                showDialog(
                                                  context: context,
                                                  builder:
                                                      (BuildContext context) {
                                                    return AlertDialog(
                                                      contentPadding:
                                                          EdgeInsets.zero,
                                                      content: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          SizedBox(height: 30),
                                                          Image.asset(Assets
                                                              .image
                                                              .successful
                                                              .path),
                                                          SizedBox(height: 10),
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(16.0),
                                                            child: Text(
                                                              context
                                                                  .l10n.congrat,
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: TextStyle(
                                                                  fontSize: 24,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w900),
                                                            ),
                                                          ),
                                                          SizedBox(height: 5),
                                                          Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10),
                                                              child: Column(
                                                                children: [
                                                                  Center(
                                                                    child: Text(
                                                                      context
                                                                          .l10n
                                                                          .confirm,
                                                                      style: TextStyle(
                                                                          fontSize:
                                                                              18,
                                                                          color:
                                                                              Colors.grey),
                                                                    ),
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          8),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Text(
                                                                        context
                                                                            .l10n
                                                                            .id,
                                                                        style: TextStyle(
                                                                            fontSize:
                                                                                17,
                                                                            color:
                                                                                Colors.grey),
                                                                      ),
                                                                      Text(
                                                                        "#330546549",
                                                                        style: TextStyle(
                                                                            fontSize:
                                                                                14,
                                                                            fontWeight:
                                                                                FontWeight.bold),
                                                                      )
                                                                    ],
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          15),
                                                                  Container(
                                                                    height: 1,
                                                                    color: Colors
                                                                        .grey,
                                                                    margin: EdgeInsets.symmetric(
                                                                        vertical:
                                                                            10),
                                                                  ),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Text(
                                                                        "Date",
                                                                        style: TextStyle(
                                                                            fontSize:
                                                                                18,
                                                                            color:
                                                                                Colors.grey),
                                                                      ),
                                                                      Text(
                                                                        context
                                                                            .l10n
                                                                            .rv,
                                                                        style: TextStyle(
                                                                            fontSize:
                                                                                18),
                                                                      )
                                                                    ],
                                                                  ),
                                                                  Container(
                                                                    height: 1,
                                                                    color: Colors
                                                                        .grey,
                                                                    margin: EdgeInsets.symmetric(
                                                                        vertical:
                                                                            10),
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          15),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Text(
                                                                        context
                                                                            .l10n
                                                                            .time,
                                                                        style: TextStyle(
                                                                            fontSize:
                                                                                18,
                                                                            color:
                                                                                Colors.grey),
                                                                      ),
                                                                      Text(
                                                                          context
                                                                              .l10n
                                                                              .heure,
                                                                          style:
                                                                              TextStyle(fontSize: 18))
                                                                    ],
                                                                  ),
                                                                ],
                                                              )),
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        20,
                                                                    vertical:
                                                                        10),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                ButtonReutilisable(
                                                                  size:
                                                                      screenWidth *
                                                                          0.5,
                                                                  backgroundColor:
                                                                      const Color
                                                                          .fromARGB(
                                                                          255,
                                                                          238,
                                                                          226,
                                                                          226),
                                                                  width: 110,
                                                                  height: 50,
                                                                  borderRadius:
                                                                      12,
                                                                  text: context
                                                                      .l10n
                                                                      .cancel,
                                                                  textColor:
                                                                      Colors
                                                                          .grey,
                                                                  onPressed:
                                                                      () {
                                                                    Navigator
                                                                        .push(
                                                                      context,
                                                                      // ignore: inference_failure_on_instance_creation
                                                                      MaterialPageRoute(
                                                                          builder: (context) =>
                                                                              Doctorcard()),
                                                                    );
                                                                  },
                                                                ),
                                                                ButtonReutilisable(
                                                                  size:
                                                                      screenWidth *
                                                                          0.5,
                                                                  width: 110,
                                                                  height: 50,
                                                                  borderRadius:
                                                                      12,
                                                                  text: context
                                                                      .l10n
                                                                      .avance,
                                                                  onPressed:
                                                                      () {
                                                                    Navigator
                                                                        .push(
                                                                      context,
                                                                      // ignore: inference_failure_on_instance_creation
                                                                      MaterialPageRoute(
                                                                          // ignore: lines_longer_than_80_chars
                                                                          builder: (context) =>
                                                                              // ignore: lines_longer_than_80_chars
                                                                              Doctorcard(),),
                                                                    );
                                                                  },
                                                                )
                                                              ],
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                    );
                                                  },
                                                );
                                              },
                                            )
                                            // DateTime(year),
                                          ],
                                        ),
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
                    child: const Text(
                      'View Details',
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

import 'package:flutter/material.dart';
import 'package:njureel/DateTime.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/pages/order/Order.dart';
import 'package:njureel/reutilisable/ButtonNavigation/ButtonNavigation.dart';
import 'package:njureel/reutilisable/button/view/ButtonReutilisable.dart';
import 'package:njureel/reutilisable/doctorCard/DoctorCard.dart';
import 'package:njureel/reutilisable/rowCardPoto/RowCardPhoto.dart';

class DoctorMap extends StatelessWidget {
  const DoctorMap({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 25, bottom: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.arrow_back),
                    Image.asset(Assets.image.Stroke.path)
                  ],
                ),
              ),
              Card(
                child: Center(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(Assets.image.doctor1.path),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Dr.Seck",
                            style: TextStyle(
                                fontSize: screenWidth*0.05, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            context.l10n.neurologist,
                            softWrap: true,
                            style: TextStyle(fontSize: screenWidth*0.05),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 3,
                          ),
                          const SizedBox(height: 5),
                          const Row(
                            children: [
                              CustomText(
                                                              text: 'General Hospital',
                                                            ),
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Card(
                          color: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Image.asset(Assets.image.call.path),
                          ),
                        ),
                        Card(
                          color: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Image.asset(Assets.image.camera.path),
                          ),
                        ),
                        Card(
                          color: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Image.asset(Assets.image.massege.path),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Card(
                            color: Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.all(15),
                              child: Image.asset(Assets.image.etoileR.path),
                            )),
                        const Column(
                          children: [
                            Text(
                              '4.5',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Rating')
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
              Card(
                color: Colors.white,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          const Text("Fees", style: TextStyle(fontSize: 25)),
                          Text(context.l10n.heure1,
                              style:
                                  TextStyle(fontSize: screenWidth*0.05, color: Colors.blue))
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Available time",
                              style: TextStyle(fontSize: 20)),
                          Text("09:00-10:00",
                              style: TextStyle(
                                  fontSize: screenWidth*0.05, fontWeight: FontWeight.bold))
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Calendar(),
              SizedBox(height: 10),
              Buttonnavigation(
                  leftText: context.l10n.review,
                  rightText: context.l10n.viewAll),
              SizedBox(height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(Assets.image.person.path),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Mossaraf hossain",
                            style: TextStyle(
                                fontSize: screenWidth*0.05, fontWeight: FontWeight.bold),
                          ),
                          Text(context.l10n.day),
                        ],
                      ),
                    ],
                  ),
                  Text(context.l10n.doc)
                ],
              ),
              SizedBox(height: 20),
              ButtonReutilisable(
                size: screenWidth * 0.05,
                height: 45,
                text: context.l10n.apointement,
                onPressed: () {
                  // ignore: inference_failure_on_function_invocation
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        contentPadding: EdgeInsets.zero,
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(height: 30),
                            Image.asset(Assets.image.successful.path),
                            SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text(
                                context.l10n.congrat,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: screenWidth*0.05, fontWeight: FontWeight.w900),
                              ),
                            ),
                            SizedBox(height: 5),
                            Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Column(
                                  children: [
                                    Center(
                                      child: Text(
                                        context.l10n.confirm,
                                        style: TextStyle(
                                            fontSize:screenWidth*0.05, color: Colors.grey),
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          context.l10n.id,
                                          style: TextStyle(
                                              fontSize: screenWidth*0.05, color: Colors.grey),
                                        ),
                                        Text(
                                          "#330546549",
                                          style: TextStyle(
                                              fontSize:screenWidth*0.05,
                                              fontWeight: FontWeight.bold),
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 15),
                                    Container(
                                      height: 1,
                                      color: Colors.grey,
                                      margin:
                                          EdgeInsets.symmetric(vertical: 10),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "Date",
                                          style: TextStyle(
                                              fontSize: 18, color: Colors.grey),
                                        ),
                                        Text(
                                          context.l10n.rv,
                                          style: TextStyle(fontSize: screenWidth*0.05),
                                        )
                                      ],
                                    ),
                                    Container(
                                      height: 1,
                                      color: Colors.grey,
                                      margin:
                                          EdgeInsets.symmetric(vertical: 10),
                                    ),
                                    SizedBox(height: 15),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          context.l10n.time,
                                          style: TextStyle(
                                              fontSize: screenWidth*0.05, color: Colors.grey),
                                        ),
                                        Text(context.l10n.heure,
                                            style: TextStyle(fontSize: screenWidth*0.05))
                                      ],
                                    ),
                                  ],
                                )),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  ButtonReutilisable(
                                    size: screenWidth * 0.05,
                                    backgroundColor: const Color.fromARGB(
                                        255, 238, 226, 226),
                                    width: 110,
                                    height: 50,
                                    borderRadius: 12,
                                    text: context.l10n.cancel,
                                    textColor: Colors.grey,
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        // ignore: inference_failure_on_instance_creation
                                        MaterialPageRoute(
                                            builder: (context) => Doctorcard()),
                                      );
                                    },
                                  ),
                                  ButtonReutilisable(
                                    size: screenWidth * 0.05,
                                    width: 110,
                                    height: 50,
                                    borderRadius: 12,
                                    text: context.l10n.avance,
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        // ignore: inference_failure_on_instance_creation
                                        MaterialPageRoute(
                                            builder: (context) => Order()),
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
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

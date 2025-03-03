import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/pages/doctorDetail/view/DoctorDetail.dart';
import 'package:njureel/pages/welcome/view/Welcome.dart';
import 'package:njureel/reutilisable/cardPhoto/CardPhoto.dart';

class Doctorcard extends StatelessWidget {
  const Doctorcard({super.key});

  @override
  Widget build(BuildContext context) {
    return 
          Card(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(color:const Color.fromARGB(255, 240, 235, 235), child: Image.asset(Assets.image.doctor1.path)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                        text: "doctorName",
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                    SizedBox(height: 15),
                    const CustomText(
                      text: "Dalal Jamm(neurospécialiste)",
                      fontSize: 15,
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Image.asset(Assets.image.star.path),
                        CustomText(
                          text: "",
                          fontSize: 15,
                        ),
                        Row(
                          children: [
                            CustomText(text: "(4.5)"),
                            Padding(
                              padding: const EdgeInsets.only(left: 40),
                              child: SizedBox(
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const DoctorDetail()),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color.fromARGB(
                                        255, 210, 233, 251),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 0, vertical: 0),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    child: Text(
                                      "View Details",
                                      style: TextStyle(
                                          fontSize: 18, color: Colors.blue),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                )
              ],
            ),
          )
        ;
  }
}
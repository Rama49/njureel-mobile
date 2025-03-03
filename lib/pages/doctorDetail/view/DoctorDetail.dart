import 'package:flutter/material.dart';
import 'package:njureel/feature/maps.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/reutilisable/cardPhoto/CardPhoto.dart';

class DoctorDetail extends StatelessWidget {
  const DoctorDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
          child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.arrow_back)),
                Image.asset(Assets.image.Stroke.path)
              ],
            ),
          ),
          Card(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                    color: const Color.fromARGB(255, 240, 235, 235),
                    child: Image.asset(Assets.image.doctor1.path)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                        text: "doctorName",
                        fontSize: 24,
                        fontWeight: FontWeight.bold),
                    SizedBox(height: 5),
                    const CustomText(
                      text: "Neurologue",
                      fontSize: 20,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "General hospital",
                      style: TextStyle(fontSize: 20),
                    )
                  ],
                )
              ],
            ),
          ),
          Row(
            children: [
              Card(child: Image.asset(Assets.image.call.path, width: 50)),
              Card(child: Image.asset(Assets.image.camera.path, width: 50)),
              Card(child: Image.asset(Assets.image.massege.path, width: 50)),
              Card(child: Image.asset(Assets.image.etoileR.path, width: 50)),
              const Card(child: Padding(
                padding: EdgeInsets.all(15),
                child: Column(children: [Text('4.5'),Text('data'),],),
              )),

              
            ],
          )
                ]),
              ),
        ));
  }
}

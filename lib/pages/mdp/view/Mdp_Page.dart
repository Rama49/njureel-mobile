import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/pages/mdpVerifie/view/MdpVerifie.dart';
import 'package:njureel/reutilisable/button/view/ButtonReutilisable.dart';

class Mdp_Page extends StatelessWidget {
  const Mdp_Page({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 246, 241, 243),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          context.l10n.mdpTexte,
          style: const TextStyle(fontSize: 20, color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Center(
              child: Image.asset(
                Assets.image.cle.path,
                height: 200,
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Text(
                  context.l10n.select,
                  style: TextStyle(fontSize: 15)),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.only(top: 15, bottom: 15),
              child: Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  side: const BorderSide(color: Colors.white, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Row(
                    children: [
                      ClipOval(
                        child: Container(
                            color: const Color.fromARGB(255, 177, 219, 253),
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Image.asset(Assets.image.icon.path),
                            )),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 25, bottom: 25, left: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(context.l10n.numero),
                            const Padding(
                              padding: EdgeInsets.only(left: 0),
                              child: Text("+221 77 622 65 93"),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 0, bottom: 35),
              child: Card(
                color: Colors.blue,
                shape: RoundedRectangleBorder(
                  side: const BorderSide(color: Colors.white, width: 1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Row(
                    children: [
                      ClipOval(
                        child: Container(
                            color: Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Image.asset(Assets.image.icon.path),
                            )),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 25, bottom: 25, left: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(context.l10n.mdpVerify,
                                style: const TextStyle(color: Colors.white)),
                            const Padding(
                              padding: EdgeInsets.only(left: 0),
                              child: Text("njureel@gmail.com",
                                  style: TextStyle(color: Colors.white)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            ButtonReutilisable(
              size: screenWidth * 0.06,
              text: context.l10n.send,
              onPressed: () {
                Navigator.push(
                  context,
                  // ignore: inference_failure_on_instance_creation
                  MaterialPageRoute(builder: (context) => const Mdpverifie()),
                );
              },
              backgroundColor: Colors.blue,
              textColor: Colors.white,
              borderRadius: 25,
            ),
          ],
        ),
      ),
    );
  }
}

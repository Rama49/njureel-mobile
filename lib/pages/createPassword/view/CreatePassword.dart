import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/pages/profil/view/Profil.dart';
import 'package:njureel/reutilisable/button/view/ButtonReutilisable.dart';
import 'package:njureel/reutilisable/input/InputReutilisable.dart';

class Createpassword extends StatelessWidget {
  const Createpassword({super.key});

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
            context.l10n.password,
            style: const TextStyle(fontSize: 20, color: Colors.black),
          ),
          centerTitle: true,
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 50),
              child: Image.asset(Assets.image.succes.path),
            ),
            Text(context.l10n.password, style: TextStyle(fontSize: 20)),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.l10n.labelText),
                    InputReutilisable(
                      labelText: context.l10n.labelText,
                      prefixIcon: Icons.email,
                      keyboardType: TextInputType.phone,
                    ),
                  ]),
            ),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.l10n.labelText, textAlign: TextAlign.start),
                  InputReutilisable(
                    labelText: context.l10n.confirmText,
                    prefixIcon: Icons.email,
                    keyboardType: TextInputType.phone,
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
            ButtonReutilisable(
              size: screenWidth*0.06,
              text: context.l10n.save,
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
                          SizedBox(height: 100),
                          Image.asset(Assets.image.successful.path),
                          SizedBox(height: 40),
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Text(
                              context.l10n.congrat,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.w900),
                            ),
                          ),
                          SizedBox(height: 10),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              context.l10n.textCongrat,
                              style: TextStyle(fontSize: 19),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.only(
                                right: 20, left: 20, bottom: 50),
                            child: ButtonReutilisable(
                                              size: screenWidth*0.06,

                              text: context.l10n.save,
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  // ignore: inference_failure_on_instance_creation
                                  MaterialPageRoute(
                                      builder: (context) => Profil()),
                                );
                              },
                            ),
                          )
                        ],
                      ),
                    );
                  },
                );
              },
            )
          ],
        ));
  }
}

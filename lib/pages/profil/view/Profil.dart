import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/pages/welcome/view/Welcome.dart';
import 'package:njureel/reutilisable/button/view/ButtonReutilisable.dart';
import 'package:njureel/reutilisable/input/InputReutilisable.dart';

class Profil extends StatelessWidget {
  Profil({super.key});

  final ValueNotifier<String?> selectedGender = ValueNotifier<String?>(null);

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
          context.l10n.profil,
          style: const TextStyle(fontSize: 20, color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          ClipOval(
            child: Container(
                color: const Color.fromARGB(255, 222, 220, 220),
                child: Icon(
                  Icons.person,
                  size: 80,
                  color: const Color.fromARGB(255, 187, 185, 185),
                )),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.name,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 3),
                Container(
                    height: 40,
                    child: InputReutilisable(
                      labelText: context.l10n.name,
                      prefixIcon: Icons.person,
                      keyboardType: TextInputType.text,
                    )),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.username,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 3),
                Container(
                  height: 40,
                  child: InputReutilisable(
                    labelText: context.l10n.username,
                    prefixIcon: Icons.person,
                    keyboardType: TextInputType.text,
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.emailAdresse,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 3),
                Container(
                  height: 40,
                  child: InputReutilisable(
                    labelText: context.l10n.emailAdresse,
                    prefixIcon: Icons.email,
                    keyboardType: TextInputType.text,
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.phoneNumber,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 3),
                Container(
                  height: 40,
                  child: InputReutilisable(
                    labelText: context.l10n.phoneNumber,
                    prefixIcon: Icons.phone,
                    keyboardType: TextInputType.text,
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.birth,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 3),
                Container(
                  height: 40,
                  child: InputReutilisable(
                    labelText: context.l10n.birth,
                    prefixIcon: Icons.calendar_month,
                    keyboardType: TextInputType.datetime,
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.gender,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
               const SizedBox(height: 3),
                Container(
                  height:45,
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: context.l10n.gender,
                      prefixIcon: const Icon(Icons.person),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    items: [
                      DropdownMenuItem(
                        value: "Masculin",
                        child: Text("Masculin"),
                      ),
                      DropdownMenuItem(
                        value: "Féminin",
                        child: Text("Féminin"),
                      ),
                    ],
                    onChanged: (value) {
                      selectedGender.value = value;
                    },
                    value: selectedGender.value,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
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
                          const SizedBox(height: 100),
                          Image.asset(Assets.image.successful.path),
                          const SizedBox(height: 40),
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
                              style: const TextStyle(fontSize: 19),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.only(
                                right: 20, left: 20, bottom: 50),
                            child: ButtonReutilisable(
                              size: screenWidth*0.06,
                              text: context.l10n.back,
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  // ignore: inference_failure_on_instance_creation
                                  MaterialPageRoute(
                                      builder: (context) => const Welcome(),),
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
      ),
    );
  }

 
}

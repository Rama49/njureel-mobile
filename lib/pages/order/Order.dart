// import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
// import 'package:path_provider/path_provider.dart';

class Order extends StatefulWidget {
  @override
  _OrderState createState() => _OrderState();
}

class _OrderState extends State<Order> {
  // final Dio dio = Dio();
  String statusMessage = "";

  // Fonction pour télécharger un fichier
  Future<void> downloadFile() async {
    try {
      // Obtenir le répertoire des documents de l'application
      // var dir = await getApplicationDocumentsDirectory();
      // String savePath = "${dir.path}/fichier_téléchargé.pdf"; // Où le fichier sera sauvegardé

      // URL d'exemple du fichier PDF
      // String fileUrl = "https://www.undp.org/sites/g/files/zskgke326/files/publications/SANT%C3%89.pdf";

      // Afficher un message pendant le téléchargement
      setState(() {
        statusMessage = "Téléchargement en cours...";
      });

      // Télécharger le fichier avec Dio
      // await dio.download(fileUrl, savePath);

      // Affichage du message de succès
      // setState(() {
      //   statusMessage = "Téléchargement réussi! Fichier sauvegardé à : $savePath";
      // });
      // print("Fichier téléchargé avec succès à : $savePath");
    } catch (e) {
      // Gérer les erreurs
      setState(() {
        statusMessage = "Erreur lors du téléchargement: $e";
      });
      print("Erreur lors du téléchargement : $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Téléchargement de Fichier"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Un titre et une description de l'action
            Text(
              'Téléchargez un fichier PDF',
              style: TextStyle(fontSize: screenWidth * 0.07, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              'Appuyez sur le bouton pour télécharger un fichier depuis un lien.',
              style: TextStyle(fontSize: screenWidth * 0.05),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),

            // Bouton pour démarrer le téléchargement
            ElevatedButton(
              onPressed: downloadFile,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  'Télécharger le fichier',
                  style: TextStyle(fontSize: screenWidth * 0.05),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Affichage du message d'état (succès ou erreur)
            Text(
              statusMessage,
              style: TextStyle(fontSize: screenWidth * 0.04, color: Colors.blue),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}



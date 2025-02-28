import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart'; 

class CardPhoto extends StatelessWidget {
  final String imagePath;
  final String doctorName;
  final String role;
  final String fee;
  final String rating;

  const CardPhoto( {
    Key? key,
    required this.imagePath,
    required this.doctorName,
    required this.role,
    required this.fee,
    required this.rating,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomImage(imagePath: imagePath),
            CustomText(text: doctorName, fontSize: 18, fontWeight: FontWeight.bold),
            CustomText(text: role),
            Row(
              children: [
                CustomText(text: fee, fontSize: 15),
                Padding(
                  padding: const EdgeInsets.only(left: 80),
                  child: Row(
                    children: [
                      Image.asset(Assets.image.star.path), // Remplacez par votre icône
                      CustomText(text: rating),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CustomImage extends StatelessWidget {
  final String imagePath;

  const CustomImage({Key? key, required this.imagePath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Image.asset(imagePath),
    );
  }
}

class CustomText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;

  const CustomText({
    Key? key,
    required this.text,
    this.fontSize,
    this.fontWeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize ?? 14, // Valeur par défaut si non fourni
        fontWeight: fontWeight ?? FontWeight.normal, // Valeur par défaut si non fourni
      ),
    );
  }
}

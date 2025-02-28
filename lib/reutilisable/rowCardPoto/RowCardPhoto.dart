import 'package:flutter/material.dart';
import 'package:njureel/gen/assets.gen.dart';

class Rowcardphoto extends StatelessWidget {
  final String imagePath;
  final String doctorName;
  final String role;
  final String fee;
  final String rating;
  final Color color;
  final Color colore;

  const Rowcardphoto({
    Key? key,
    required this.imagePath,
    required this.doctorName,
    required this.role,
    required this.fee,
    required this.rating,
    required this.color,
    required this.colore,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomImage(imagePath: imagePath),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                    text: doctorName,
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
                    Container(
                        color: color,
                        child: CustomText(
                          text: fee,
                          fontSize: 15,
                          colore: colore,
                        )),
                    Padding(
                      padding: const EdgeInsets.only(left: 80),
                      child: Row(
                        children: [
                          Image.asset(Assets.image.star.path),
                          CustomText(text: rating),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            )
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
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: Image.asset(imagePath),
    );
  }
}

class CustomText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? colore;

  const CustomText({
    Key? key,
    required this.text,
    this.fontSize,
    this.fontWeight,
    this.colore,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize ?? 14, // Valeur par défaut si non fourni
        fontWeight:
            fontWeight ?? FontWeight.normal, // Valeur par défaut si non fourni
      ),
    );
  }
}

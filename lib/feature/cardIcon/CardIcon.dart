import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:njureel/feature/favorisIcon/FavoriteIcon.dart';
import 'package:njureel/gen/assets.gen.dart';
import 'package:njureel/l10n/l10n.dart';
import 'package:njureel/reutilisable/cardPhoto/CardPhoto.dart';

class CardIcon extends StatelessWidget {
  const CardIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 7),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(Assets.image.doctor1.path),
              CustomText(
                  text: "Dr.Gavin", fontSize: 18, fontWeight: FontWeight.bold),
              CustomText(text: context.l10n.neurologist),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                 Row(children: [
                   Image.asset(Assets.image.star.path),
                  CustomText(text: "(4.9)", fontSize: 15),
                 ],),
                 FavoriteIcon()
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

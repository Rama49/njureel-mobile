import 'package:flutter/material.dart';

class ButtonReutilisable extends StatelessWidget {
  const ButtonReutilisable({
    required this.text,
    required this.onPressed,
    super.key,
    this.backgroundColor = Colors.blue,
    this.textColor = Colors.white,
    this.width = 330,
    this.height = 60,
    this.borderRadius = 20,
    required this.size,
  });
  final String text;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final double width;
  final double height;
  final double borderRadius;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: size, color: textColor),
        ),
      ),
    );
  }
}

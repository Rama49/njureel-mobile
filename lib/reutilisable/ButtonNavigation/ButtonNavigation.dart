import 'package:flutter/material.dart';

class Buttonnavigation extends StatelessWidget {
  final String leftText;
  final String rightText;
  final TextStyle? leftTextStyle;
  final TextStyle? rightTextStyle;
  final VoidCallback? onRightTap;

  const Buttonnavigation({
    Key? key,
    required this.leftText,
    required this.rightText,
    this.leftTextStyle,
    this.rightTextStyle,
    this.onRightTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          leftText,
          style: leftTextStyle ??
              TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        GestureDetector(
          onTap: onRightTap,
          child: Text(
            rightText,
            style: rightTextStyle ??
                TextStyle(color: Colors.blue, fontSize: 20), // Style par défaut
          ),
        ),
      ],
    );
  }
}

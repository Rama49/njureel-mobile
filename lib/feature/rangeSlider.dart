import 'package:flutter/material.dart';

class PriceRangeSlider extends StatelessWidget {
  final ValueNotifier<RangeValues> rangeNotifier =
      ValueNotifier(const RangeValues(0, 80));

  PriceRangeSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<RangeValues>(
      valueListenable: rangeNotifier,
      builder: (context, rangeValues, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                  top: 20, right: 10, left: 10),
              child: Text(
                "Price Range",
                style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold,),
              ),
            ),
            RangeSlider(
              values: rangeValues,
              min: 0,
              max: 100,
              divisions: 100,
              onChanged: (RangeValues values) {
                rangeNotifier.value = values;
              },
              activeColor: Colors.blue,
              inactiveColor: Colors.grey[300],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "\$${rangeValues.start.round()}%",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "\$${rangeValues.end.round()}%",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            )
          ],
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/models/image_with_label_item.dart';

class ResultsRow extends StatelessWidget {
  final List<ImageWithLabelItem> items;
  final double columnSeparation;
  final MainAxisAlignment mainAxisAlignment;
  final double rowSeparation;
  final double separtorSize;

  const ResultsRow({
    super.key,
    required this.items,
    this.mainAxisAlignment = MainAxisAlignment.spaceEvenly,
    this.columnSeparation = 10,
    this.rowSeparation = 36,
    this.separtorSize = 19,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items.map((item) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: SizedBox(
                child: Row(
                  mainAxisAlignment: mainAxisAlignment,
                  children: [
                    Image(image: item.leftImage, width: 45),
                    Text(item.leftSeparator,
                        style: TextStyle(
                            fontFamily: "poetsenone", fontSize: separtorSize)),
                    Text(item.leftLabel,
                        style: const TextStyle(
                            fontFamily: "poetsenone", fontSize: 18)),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: columnSeparation,
            ),
            Expanded(
              child: SizedBox(
                child: Row(
                  mainAxisAlignment: mainAxisAlignment,
                  children: [
                    Image(image: item.rightImage, width: 45),
                    Text(item.rightSeparator,
                        style: TextStyle(
                            fontFamily: "poetsenone", fontSize: separtorSize)),
                    Text(item.rightLabel,
                        style: const TextStyle(
                            fontFamily: "poetsenone", fontSize: 18)),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: rowSeparation,
            ),
          ],
        );
      }).toList(),
    );
  }
}

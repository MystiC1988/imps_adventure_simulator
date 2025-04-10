import 'package:flutter/material.dart';
import 'package:imps_adventure_simulator/models/image_with_label_item.dart';

class ResourcesRow extends StatelessWidget {
  final List<ImageWithLabelItem> items;
  final double columnSeparation;
  final MainAxisAlignment mainAxisAlignment;
  final double rowSeparation;
  final double separtorSize;

  const ResourcesRow({
    super.key,
    required this.items,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.columnSeparation = 10,
    this.rowSeparation = 36,
    this.separtorSize = 17,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.map((item) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SizedBox(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image(image: item.leftImage, width: 45),
                    const SizedBox(
                      width: 5,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.leftLabel,
                            textAlign: TextAlign.left,
                            style: const TextStyle(
                                fontFamily: "poetsenone", fontSize: 18)),
                        Text(item.leftSeparator,
                            style: TextStyle(
                                fontFamily: "poetsenone",
                                fontSize: separtorSize)),
                      ],
                    )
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
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image(image: item.rightImage, width: 45),
                    const SizedBox(
                      width: 5,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.rightLabel,
                            textAlign: TextAlign.left,
                            style: const TextStyle(
                                fontFamily: "poetsenone", fontSize: 18)),
                        Text(item.rightSeparator,
                            style: TextStyle(
                                fontFamily: "poetsenone",
                                fontSize: separtorSize)),
                      ],
                    )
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

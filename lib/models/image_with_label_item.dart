import 'package:flutter/material.dart';

class ImageWithLabelItem {
  final AssetImage leftImage;
  final String leftSeparator;
  final String leftLabel;
  final AssetImage rightImage;
  final String rightSeparator;
  final String rightLabel;

  ImageWithLabelItem(
      {this.leftSeparator = "-",
      this.rightSeparator = "-",
      required this.leftImage,
      required this.leftLabel,
      required this.rightImage,
      required this.rightLabel});
}

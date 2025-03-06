import 'package:flutter/material.dart';

class DropdownOption<T> {
  final String label;
  final ImageProvider icon;
  final T value;

  DropdownOption(
      {required this.label, required this.icon, required this.value});
}

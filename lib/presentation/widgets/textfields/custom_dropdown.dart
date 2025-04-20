import 'package:flutter/material.dart';

class CustomDropdown<T> extends StatelessWidget {
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;
  final String hintText;
  final ImageProvider backgroundImage;
  final double width;
  final bool enabled;
  final double height;

  const CustomDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    required this.hintText,
    required this.backgroundImage,
    this.enabled = true,
    this.width = 115,
    this.height = 40,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: backgroundImage,
          fit: BoxFit.fill,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<T>(
            value: value,
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: 44,
            isExpanded: true,
            borderRadius: BorderRadius.circular(20),
            isDense: true,
            hint: Text(
              style: const TextStyle(fontSize: 30),
              hintText,
            ),
            style: const TextStyle(
                color: Color.fromARGB(255, 0, 0, 0),
                fontSize: 20,
                fontFamily: 'poetsenone'),
            items: items,
            onChanged: enabled ? onChanged : null,
          ),
        ),
      ),
    );
  }
}

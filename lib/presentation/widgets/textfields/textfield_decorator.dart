import 'package:flutter/material.dart';

class TextFieldDecorator extends StatelessWidget {
  final double width;
  final double height;
  final TextFormField textField;
  final AssetImage backgroundImage;
  final TextEditingController? controller;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final EdgeInsetsGeometry contentPadding;

  const TextFieldDecorator({
    super.key,
    required this.width,
    required this.height,
    required this.backgroundImage,
    this.controller,
    this.textStyle,
    this.hintStyle,
    // Ajusta el padding según el diseño de la imagen (por ejemplo, para no tapar el dado)
    this.contentPadding =
        const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
    required this.textField,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      // Usamos la imagen recibida para el fondo
      decoration: BoxDecoration(
        image: DecorationImage(
          image: backgroundImage,
          fit: BoxFit.fill,
        ),
      ),
      // Se coloca el TextField sobre la imagen
      child: Padding(
          padding: const EdgeInsets.only(right: 5, bottom: 3),
          child: textField),
    );
  }
}

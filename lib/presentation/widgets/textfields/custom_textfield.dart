import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final double width;
  final double height;
  final AssetImage backgroundImage;
  final String hintText;
  final TextEditingController? controller;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final EdgeInsetsGeometry contentPadding; 

  const CustomTextField({
    super.key,
    required this.width,
    required this.height,
    required this.backgroundImage,
    this.hintText = '',
    this.controller,
    this.textStyle,
    this.hintStyle,
    // Ajusta el padding según el diseño de la imagen (por ejemplo, para no tapar el dado)
    this.contentPadding =
        const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
      child: TextField(
        textAlign: TextAlign.right,
        controller: controller,
        style: textStyle ??
            const TextStyle(
                color: Colors.black, fontSize: 15, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: hintStyle ??
              const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          border:
              InputBorder.none, // Eliminamos el borde para integrarlo al diseño
          contentPadding: contentPadding,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class CustomImageButton extends StatefulWidget {
  final VoidCallback onPressed;
  final AssetImage normalImage;
  final AssetImage pressedImage;
  final AssetImage disabledImage;
  final double height;
  final double width;
  final bool isEnabled;

  const CustomImageButton({
    super.key,
    required this.onPressed,
    required this.normalImage,
    required this.pressedImage,
    required this.disabledImage,
    this.height = 40,
    this.width = 40,
    this.isEnabled = true,
  });

  @override
  State<CustomImageButton> createState() => _CustomImageButtonState();
}

class _CustomImageButtonState extends State<CustomImageButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    AssetImage currentImage = widget.isEnabled
        ? (_isPressed ? widget.pressedImage : widget.normalImage)
        : widget.disabledImage;

    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: GestureDetector(
        onTapDown:
            widget.isEnabled ? (_) => setState(() => _isPressed = true) : null,
        onTapUp:
            widget.isEnabled ? (_) => setState(() => _isPressed = false) : null,
        onTapCancel:
            widget.isEnabled ? () => setState(() => _isPressed = false) : null,
        onTap: widget.isEnabled ? widget.onPressed : null,
        child: Image(
          image: currentImage,
          fit: BoxFit.cover,
          height: widget.height,
          width: widget.width,
        ),
      ),
    );
  }
}

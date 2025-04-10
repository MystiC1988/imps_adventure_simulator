import 'package:animate_do/animate_do.dart';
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
    this.height = 38,
    this.width = 38,
    this.isEnabled = true,
  });

  @override
  State<CustomImageButton> createState() => _CustomImageButtonState();
}

class _CustomImageButtonState extends State<CustomImageButton> {
  bool _isPressed = false;
  late AnimationController controller;

  @override
  Widget build(BuildContext context) {
    AssetImage currentImage = widget.isEnabled
        ? (_isPressed ? widget.pressedImage : widget.normalImage)
        : widget.disabledImage;

    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: GestureDetector(
        onTapDown: widget.isEnabled
            ? (_) => setState(() {
                  _isPressed = true;
                  controller.reset();
                  controller.forward();
                })
            : null,
        onTapUp:
            widget.isEnabled ? (_) => setState(() => _isPressed = false) : null,
        onTapCancel:
            widget.isEnabled ? () => setState(() => _isPressed = false) : null,
        onTap: widget.isEnabled ? widget.onPressed : null,
        child: Pulse(
          controller: (animationCtrl) => controller = animationCtrl,
          duration: const Duration(milliseconds: 500),
          to: 1.2,
          manualTrigger: true,
          child: Image(
            image: currentImage,
            fit: BoxFit.cover,
            height: widget.height,
            width: widget.width,
          ),
        ),
      ),
    );
  }
}

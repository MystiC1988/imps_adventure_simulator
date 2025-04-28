import 'package:flutter/material.dart';

class CustomIconButton extends StatefulWidget {
  final VoidCallback onPressed;

  final Color iconColor;
  final IconData icon;
  final double iconSize;
  final AssetImage normalImage;
  final AssetImage pressedImage;
  final AssetImage disabledImage;
  final double height;
  final double width;
  final bool isEnabled;
  final EdgeInsetsGeometry textPadding;

  const CustomIconButton({
    super.key,
    required this.onPressed,
    required this.icon,
    this.normalImage = const AssetImage('assets/images/btn_normal.png'),
    this.pressedImage = const AssetImage('assets/images/btn_pressed.png'),
    this.disabledImage = const AssetImage('assets/images/btn_disabled.png'),
    this.height = 40,
    this.width = 200,
    this.iconSize = 24,
    this.iconColor = const Color.fromARGB(255, 32, 32, 32),
    this.isEnabled = true,
    this.textPadding = const EdgeInsets.symmetric(horizontal: 12),
  });

  @override
  State<CustomIconButton> createState() => _CustomTextButtonState();
}

class _CustomTextButtonState extends State<CustomIconButton> {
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
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image(
              image: currentImage,
              fit: BoxFit.fill,
              height: widget.height,
              width: widget.width,
            ),
            Padding(
              padding: widget.textPadding,
              child: Icon(widget.icon,
                  color: widget.iconColor, size: widget.iconSize),
            ),
          ],
        ),
      ),
    );
  }
}

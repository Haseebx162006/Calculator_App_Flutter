import 'package:flutter/material.dart';

class ButtonGradient extends StatefulWidget {
  final String? title;
  final VoidCallback onPressed;
  final Icon? icon;

  const ButtonGradient({super.key, this.title, required this.onPressed, this.icon});

  @override
  State<ButtonGradient> createState() => _ButtonState();
}

class _ButtonState extends State<ButtonGradient> {
  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    // Background color for button
    final Color buttonColor = isDark ? Color(0xff27292E) : Colors.grey.shade200;

    return SizedBox(
      height: 70,
      width: 70,
      child: ElevatedButton(
        onPressed: widget.onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.all(0),
          shape: CircleBorder(),
          backgroundColor: buttonColor,
          shadowColor: Colors.black54,
          elevation: 5,
        ),
        child: Center(
          child: widget.icon ??
              ShaderMask(
                shaderCallback: (bounds) {
                  return LinearGradient(
                    colors: [Colors.yellow, Color(0xff8B2D6E), Colors.pink],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height));
                },
                child: Text(
                  widget.title ?? "AC",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white, // Base color needed for ShaderMask
                  ),
                ),
              ),
        ),
      ),
    );
  }
}

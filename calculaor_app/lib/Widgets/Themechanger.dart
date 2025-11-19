import 'package:flutter/material.dart';

class ThemeToggleButton extends StatefulWidget {
  final ValueNotifier<bool> isDarkMode;

  const ThemeToggleButton({super.key, required this.isDarkMode});

  @override
  State<ThemeToggleButton> createState() => _ThemeToggleButtonState();
}

class _ThemeToggleButtonState extends State<ThemeToggleButton> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: widget.isDarkMode,
      builder: (context, value, _) {
        final Color backgroundColor =
        value ? const Color(0xff1E1E1E) : Colors.grey.shade200;

        return SizedBox(
          height: 70,
          width: 70,
          child: ElevatedButton(
            onPressed: () {
              widget.isDarkMode.value = !widget.isDarkMode.value;
            },
            style: ElevatedButton.styleFrom(
              shape: CircleBorder(),
              backgroundColor: backgroundColor,
              padding: EdgeInsets.all(2),
            ),
            child: ShaderMask(
              shaderCallback: (Rect bounds) {
                return LinearGradient(
                  colors: [Colors.yellow, Color(0xff8B2D6E), Colors.pink],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ).createShader(bounds);
              },
              child: Icon(
                Icons.dark_mode,
                size: 32,
                color: Colors.white, // base color for ShaderMask
              ),
            ),
          ),
        );
      },
    );
  }
}

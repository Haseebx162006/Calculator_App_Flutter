import 'package:flutter/material.dart';

class ClearButton extends StatelessWidget {
  final VoidCallback onClear;

  const ClearButton({super.key, required this.onClear});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme
        .of(context)
        .brightness == Brightness.dark;
    final Color buttonColor = isDark ? Color(0xff27292E) : Colors.grey.shade200;

    return SizedBox(
      height: 70,
      width: 70,
      child: ElevatedButton(
        onPressed: onClear,
        child: Icon(
          Icons.backspace_outlined, // Icon for deleting one character
          color: isDark ? Colors.white : Colors.black,
        ),
        style: ElevatedButton.styleFrom(
          shape: CircleBorder(),
          backgroundColor: buttonColor,
          padding: EdgeInsets.all(2),
        ),
      ),
    );
  }
}

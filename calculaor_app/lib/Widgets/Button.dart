import 'package:flutter/material.dart';

class Button extends StatefulWidget {
  final String? title;
  final VoidCallback onPressed;
  final Icon? icon;
  const Button({super.key,this.title, required this.onPressed, this.icon});

  @override
  State<Button> createState() => _ButtonState();
}

class _ButtonState extends State<Button> {
  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDark ? Colors.white : Colors.black;
    final Color buttoncolor = isDark ? Color(0xff27292E) : Colors.grey.shade200;
    return SizedBox(
      height: 70,
      width: 70,
      child: ElevatedButton(
        onPressed: widget.onPressed,
        child: widget.icon ??
            Text(
              widget.title ?? "",
              style: TextStyle(
                color: textColor,
                fontSize: 30,
              ),
            ),
        style: ElevatedButton.styleFrom(
          shape:CircleBorder(),
          backgroundColor: buttoncolor,
          padding: EdgeInsets.all(2),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class GradientEqualsButton extends StatelessWidget {
  final VoidCallback onPressed;

  const GradientEqualsButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(

        fixedSize: const Size(70, 160),

        // Remove default background color to allow gradient to show
        backgroundColor: Colors.transparent,

        // No elevation for a flat look, or adjust as needed
        elevation: 0,

        // No padding on the button itself, the shape will handle it
        padding: EdgeInsets.zero,

        // Define the shape with rounded corners (StadiumBorder for pill shape)
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40), // Half of the shorter side for a perfect pill
        ),
      ).copyWith(
        // Apply the gradient as an overlay. This is a common way to add gradients to buttons.
        // We set the background color to a MaterialStateProperty to apply the gradient.
        overlayColor: MaterialStateProperty.resolveWith<Color?>(
              (Set<MaterialState> states) {
            if (states.contains(MaterialState.pressed)) {
              // Optional: A slightly darker shade when pressed
              return Colors.white.withOpacity(0.2);
            }
            return null; // Use the default overlay color
          },
        ),
      ),
      child: Ink(
        decoration: BoxDecoration(
          // Define the linear gradient here
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFF0066), // A vibrant pink
              Color(0xFFFFA500), // A bright orange
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(40), // Match the button's shape
        ),
        // The child of Ink will be the content (the equals sign)
        child: Container(
          // Ensure the Container fills the Ink decoration
          alignment: Alignment.center,
          constraints: BoxConstraints.expand(),
          child: const Text(
            '=',
            style: TextStyle(
              fontSize: 40, // Adjust font size as needed
              color: Colors.white,
              fontWeight: FontWeight.w400, // Medium weight for the equals sign
            ),
          ),
        ),
      ),
    );
  }
}
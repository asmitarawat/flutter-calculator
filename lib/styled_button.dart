import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StyledButton extends StatelessWidget {
  final String text;
  final onPressed;

  const StyledButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 212, 202, 240),
        minimumSize: Size(80, 80),
      ),

      onPressed: onPressed,
      child: Text(
        text,
        style: GoogleFonts.poppins(
          color: const Color.fromARGB(255, 38, 13, 109),
          fontSize: 30,
        ),
      ),
    );
  }
}

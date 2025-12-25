import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButtomHere extends StatelessWidget {
  final Color bgcolor;
  final String data;
  const CustomButtomHere(
      {super.key, required this.bgcolor, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50.0),
        color: bgcolor,
      ),
      child: Center(
        child: Text(
          data,
          style:
              GoogleFonts.figtree(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}

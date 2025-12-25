import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(width: 2),
          color: Colors.amber,
          borderRadius: BorderRadius.circular(20)),
      height: 160,
      width: 160,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Image.asset(
          'assets/apliances.jpg',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

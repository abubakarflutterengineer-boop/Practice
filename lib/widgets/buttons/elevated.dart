import 'package:flutter/material.dart';

class Elevated extends StatelessWidget {
  final String text;
  final Color bacgroundcolor;
  final Color foreground;
  final Color front;
  final double size;
  final VoidCallback onPressed;
  const Elevated({
    super.key,
    required this.text,
    required this.onPressed,
    required this.bacgroundcolor,
    required this.front,
    required this.size,
    required this.foreground,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        fixedSize:const Size(70, 70),
        backgroundColor: bacgroundcolor,
        foregroundColor: foreground,
        textStyle: TextStyle(
          fontSize: size,
          color: front,
        ),
      ),
      child: Text(text),
    );
  }
}

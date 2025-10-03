import 'package:flutter/material.dart';

class BotonAtom extends StatelessWidget{
  final String label;
  final VoidCallback onPressed;
  final Color background;
  final Color textColor;

  const BotonAtom({
    Key?key,
    required this.label,
    required this.onPressed,
    this.background = Colors.blue,
    this.textColor = Colors.white,
  }):super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: background,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12)
      ),
      child: Text(
        label,
        style: TextStyle(color: textColor),
      ),
    );
  }
}
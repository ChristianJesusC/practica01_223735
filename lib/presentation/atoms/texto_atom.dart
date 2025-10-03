import 'package:flutter/material.dart';

class TextoAtom extends StatelessWidget{
  final String texto;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;

  const TextoAtom({
    Key? key,
    required this.texto,
    this.fontSize = 14.0,
    this.fontWeight = FontWeight.normal,
    this.color = Colors.black,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color
      ),
    );
  }
}
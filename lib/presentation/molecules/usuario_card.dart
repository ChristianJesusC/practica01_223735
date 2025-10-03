import 'package:flutter/material.dart';
import '../atoms/texto_atom.dart';

class UsuarioCard extends StatelessWidget{
  final String nombre;
  final String correo;

  const UsuarioCard({
    Key? key,
    required this.nombre,
    required this.correo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextoAtom(
                texto: nombre,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                ),
              TextoAtom(
                texto: correo,
                fontSize: 14,
                color: Colors.grey,
                ),
            ],
          )
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../atoms/boton_atom.dart';

class ActionButtonGroup extends StatelessWidget {
  final VoidCallback onAceptar;
  final VoidCallback onCancelar;

  const ActionButtonGroup({
    Key? key,
    required this.onAceptar,
    required this.onCancelar,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: BotonAtom(
            label: 'Cancelar',
            onPressed: onCancelar,
            background: Colors.grey,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: BotonAtom(
            label: 'Aceptar',
            onPressed: onAceptar,
            background: Colors.green,
          ),
        ),
      ],
    );
  }
}
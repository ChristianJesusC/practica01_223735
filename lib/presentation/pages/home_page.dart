import 'package:flutter/material.dart';
import '../atoms/boton_atom.dart';
import '../atoms/texto_atom.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextoAtom(
          texto: 'Prueba atomica',
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const TextoAtom(
                texto: '¡Bienvenido!',
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
              const SizedBox(height: 16),
              const TextoAtom(
                texto: 'Design Atómico',
                fontSize: 16,
                color: Colors.grey,
              ),
              const SizedBox(height: 48),
              BotonAtom(
                label: 'Ver Perfil',
                onPressed: () {
                  Navigator.pushNamed(context, '/perfil');
                },
                background: Colors.blue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
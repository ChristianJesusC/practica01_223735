import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../molecules/acciones_button.dart';
import '../molecules/usuario_card.dart';
import '../provider/usuario_provider.dart';
import '../atoms/texto_atom.dart';
import '../atoms/boton_atom.dart';


class PerfilPage extends StatelessWidget {
  const PerfilPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final usuarioProvider = Provider.of<UsuarioProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const TextoAtom(
          texto: 'Perfil de Usuario',
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UsuarioCard(
              nombre: usuarioProvider.nombre,
              correo: usuarioProvider.email,
            ),
            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const TextoAtom(
                    texto: 'Contador de clicks:',
                    fontSize: 16,
                  ),
                  const SizedBox(height: 8),
                  TextoAtom(
                    texto: '${usuarioProvider.contador}',
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            ActionButtonGroup(
              onAceptar: () {
                usuarioProvider.incrementarContador();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Contador incrementado')),
                );
              },
              onCancelar: () {
                usuarioProvider.resetearContador();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Contador reseteado')),
                );
              },
            ),
            const SizedBox(height: 16),

            BotonAtom(
              label: 'Cambiar Usuario',
              onPressed: () {
                usuarioProvider.actualizarUsuario(
                  'María González',
                  'maria.gonzalez@example.com',
                );
              },
              background: Colors.orange,
            ),
          ],
        ),
      ),
    );
  }
}
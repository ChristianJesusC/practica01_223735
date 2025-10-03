import 'package:flutter/material.dart';

class UsuarioProvider extends ChangeNotifier {
  String _nombre = 'Juan Pérez';
  String _email = 'juan.perez@example.com';
  int _contador = 0;

  String get nombre => _nombre;
  String get email => _email;
  int get contador => _contador;

  void actualizarUsuario(String nuevoNombre, String nuevoEmail) {
    _nombre = nuevoNombre;
    _email = nuevoEmail;
    notifyListeners();
  }

  void incrementarContador() {
    _contador++;
    notifyListeners();
  }

  void resetearContador() {
    _contador = 0;
    notifyListeners();
  }

  void cambiarNombre(String nuevoNombre) {
    _nombre = nuevoNombre;
    notifyListeners();
  }

  void cambiarEmail(String nuevoEmail) {
    _email = nuevoEmail;
    notifyListeners();
  }
}
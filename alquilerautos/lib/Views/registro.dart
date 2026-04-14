
import 'package:flutter/material.dart';





class Registro extends StatefulWidget {
  const Registro({super.key});

  @override
  State<Registro> createState() => _RegistroState();
}

class _RegistroState extends State<Registro> { // <--- Faltaba la llave '{'
  
  final Color texto = Colors.black; 
  final Color campos = Colors.grey[200]!;
  final Color encabezado = Colors.blue;

  // Quitamos @override porque buildTextField NO existe en la clase padre
  Widget buildTextField({
    required String label,
    required IconData icon,
    bool obscure = false,
  }) {
    return TextField(
      obscureText: obscure,
      style: TextStyle(color: texto),
      decoration: InputDecoration(
        filled: true,
        fillColor: campos,
        labelText: label,
        labelStyle: TextStyle(color: texto),
        prefixIcon: Icon(icon, color: encabezado),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  @override // Este sí va aquí porque estamos sobreescribiendo el build de State
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            buildTextField(label: "Usuario", icon: Icons.person),
          ],
        ),
      ),
    );
  }
} // Solo una llave para cerrar la clase
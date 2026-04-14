import 'package:flutter/material.dart';

class RegistroUsuarioScreen extends StatefulWidget {
  const RegistroUsuarioScreen({super.key});

  @override
  State<RegistroUsuarioScreen> createState() => _RegistroUsuarioScreenState();
}

class _RegistroUsuarioScreenState extends State<RegistroUsuarioScreen> {
  // Tus colores corporativos
  final Color primario = const Color.fromARGB(255, 247, 68, 37);
  final Color secundario = const Color.fromARGB(255, 28, 176, 235);
  final Color texto = const Color.fromARGB(255, 10, 10, 10);

  // Controladores para los campos solicitados
  final TextEditingController _nombreController = TextEditingController();
 
  final TextEditingController _correoController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Conductor'),
        backgroundColor: primario,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Icon(Icons.assignment_ind_outlined, size: 80, color: secundario),
            const SizedBox(height: 20),
            Text(
              "Crea tu cuenta para empezar a conducir",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: texto.withOpacity(0.7)),
            ),
            const SizedBox(height: 30),

            // Campo: Nombre Completo
            _buildInputField(
              label: "Nombre Completo",
              hint: "Ej juan camilo ",
              icon: Icons.person,
              controller: _nombreController,
            ),
            const SizedBox(height: 20),

            // Campo: Número de Licencia
          
            const SizedBox(height: 20),

            // Campo: Correo Electrónico
            _buildInputField(
              label: "Correo Electrónico",
              hint: "usuario@ejemplo.com",
              icon: Icons.email,
              controller: _correoController,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 20),

            // Campo: Contraseña
            _buildInputField(
              label: "Contraseña",
              hint: "12345",
              icon: Icons.lock,
              controller: _passwordController,
              obscure: true,
            ),

            const SizedBox(height: 40),

            // Botón Principal
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  // Aquí procesas los datos de:
                  // _nombreController.text, _licenciaController.text, etc.
                  print("Registrando: ${_nombreController.text}");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primario,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "REGISTRARME",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget reutilizable para los campos
  Widget _buildInputField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    bool obscure = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: primario),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: secundario, width: 2),
        ),
      ),
    );
  }
}
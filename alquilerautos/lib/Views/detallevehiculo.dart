import 'package:flutter/material.dart';

class DetalleVehiculoScreen extends StatelessWidget {
  final Map<String, dynamic> auto;

  const DetalleVehiculoScreen({super.key, required this.auto});

  @override
  Widget build(BuildContext context) {
    // Colores de tu paleta
    final Color primario = const Color.fromARGB(255, 247, 68, 37);
    final Color secundario = const Color.fromARGB(255, 28, 176, 235);
    final bool disponible = auto['disponibilidad'] == 1;

    return Scaffold(
      appBar: AppBar(
        title: Text('${auto['marca']} ${auto['modelo']}'),
        backgroundColor: primario,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagen destacada
            Hero(
              tag: auto['modelo'], // Animación suave entre pantallas
              child: Image.network(
                auto['imageUrl'],
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Fila de Marca y Precio
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        auto['marca'],
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: primario,
                        ),
                      ),
                      Text(
                        auto['precio'],
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'Modelo: ${auto['modelo']} (${auto['anio']})',
                    style: TextStyle(fontSize: 18, color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 15),

                  // Estado de disponibilidad
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: disponible ? Colors.green[100] : Colors.red[100],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      disponible ? "DISPONIBLE AHORA" : "NO DISPONIBLE",
                      style: TextStyle(
                        color: disponible ? Colors.green[800] : Colors.red[800],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const Divider(height: 40),

                  // Sección de Características (Ejemplos estáticos)
                  const Text(
                    "Características",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildInfoIcon(Icons.settings, "Automático"),
                      _buildInfoIcon(Icons.person, "5 Pasajeros"),
                      _buildInfoIcon(Icons.ac_unit, "Aire Acond."),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Botón de Alquiler
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: disponible ? () {
                        // Lógica para reservar
                      } : null, // Deshabilitado si no hay disponibilidad
                      style: ElevatedButton.styleFrom(
                        backgroundColor: secundario,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text(
                        "RESERVAR AHORA",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoIcon(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.grey[600], size: 30),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
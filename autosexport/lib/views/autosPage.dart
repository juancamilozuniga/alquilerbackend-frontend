import 'package:flutter/material.dart';
import '../controllers/autosController.dart';

class AutosPage extends StatefulWidget {
  @override
  State<AutosPage> createState() => _AutosPageState();
}

class _AutosPageState extends State<AutosPage> {
  final AutosController controller = AutosController();

  late Future<List<Map<String, dynamic>>> autosFuture;

  @override
  void initState() {
    super.initState();
    autosFuture = controller.obtenerAutosDisponibles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de Autos')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: autosFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Error al cargar datos'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No hay autos disponibles'));
          }

          final autos = snapshot.data!;

          return ListView.builder(
            itemCount: autos.length,
            itemBuilder: (context, index) {
              final auto = autos[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: Image.network(
                    (auto['imagen'] ?? '').toString(),
                    width: 60,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.car_rental),
                  ),
                  title: Text('${auto['marca']} ${auto['modelo']}'),
                  subtitle: Text(
                    'Año: ${auto['anio']} - \$${auto['valorAlquiler']}',
                  ),
                  trailing: Icon(
                    auto['disponibilidad'] == 1
                        ? Icons.check_circle
                        : Icons.cancel,
                    color: auto['disponibilidad'] == 1
                        ? Colors.green
                        : Colors.red,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
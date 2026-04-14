

import 'package:alquilerautos/Views/detallevehiculo.dart';
import 'package:alquilerautos/Views/loginScreen.dart';
import 'package:alquilerautos/Views/menuDrawerPerfil.dart';
import 'package:alquilerautos/Views/registrousuario.dart';
import 'package:flutter/material.dart';

class Menuprincipal extends StatefulWidget {
  const Menuprincipal({super.key});

  @override
  State<Menuprincipal> createState() => MenuprincipalState();
}

class MenuprincipalState extends State<Menuprincipal> {
  final Color fondo = const Color(0xFFFFFFFF);
  final Color primario = const Color.fromARGB(255, 247, 68, 37);
  final Color secundario = const Color.fromARGB(255, 28, 176, 235);
  final Color texto = const Color.fromARGB(255, 10, 10, 10);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      drawer: const Menudrawerperfil(),
      appBar: AppBar(
        title: const Text('Alquiler de vehiculos'),
        backgroundColor: primario,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: primario),
                hintText: "Buscar...",
                hintStyle: TextStyle(color: texto.withOpacity(0.5)),
                filled: true,
                fillColor: secundario.withOpacity(0.1), // Suavizado para que no tape el texto
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: ListView.builder(
                itemCount: listaDeAutos.length,
                itemBuilder: (BuildContext context, int index) {
                  final auto = listaDeAutos[index]; // Extraemos el auto actual
                  return Card( // Agregué un Card para mejorar la vista
                    child: ListTile(
                      leading: Image.network(
                        auto['imageUrl'],
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                      title: Text('${auto['marca']} Modelo ${auto['modelo']}'),
                      subtitle: Text('Año: ${auto['anio']} - ${auto['precio']}'),
                      trailing: Icon(Icons.arrow_forward_ios, color: secundario),
                      onTap: () {
                        // NAVEGACIÓN A DETALLES: Pasamos el mapa 'auto'
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalleVehiculoScreen(auto: auto),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 0) {
            // Ya estás en Inicio, podrías recargar o hacer scroll al inicio
          } else if (index == 1) {
            // NAVEGACIÓN A REGISTRO: Solo cuando tocas el icono de Usuario
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const RegistroUsuarioScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Usuario',
          ),
        ],
      ),
    );
  }
}

// ... La lista de autos se mantiene igual debajo

List<Map<String, dynamic>> listaDeAutos = [
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'Toyota',
    'modelo': 'Corolla',
    'anio': '2022',
    'disponibilidad': 1,
    'precio': '\$99.99/día'
  },
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'Nissan',
    'modelo': 'Sentra',
    'anio': '2021',
    'disponibilidad': 1,
    'precio': '\$89.99/día'
  },
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'Ford',
    'modelo': 'Mustang',
    'anio': '2023',
    'disponibilidad': 0,
    'precio': '\$199.99/día'
  },
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'Chevrolet',
    'modelo': 'Camaro',
    'anio': '2020',
    'disponibilidad': 1,
    'precio': '\$150.00/día'
  },
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'Honda',
    'modelo': 'Civic',
    'anio': '2022',
    'disponibilidad': 1,
    'precio': '\$95.00/día'
  },
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'Hyundai',
    'modelo': 'Elantra',
    'anio': '2021',
    'disponibilidad': 1,
    'precio': '\$85.00/día'
  },
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'Kia',
    'modelo': 'Sportage',
    'anio': '2023',
    'disponibilidad': 1,
    'precio': '\$110.00/día'
  },
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'Mazda',
    'modelo': 'CX-5',
    'anio': '2022',
    'disponibilidad': 0,
    'precio': '\$120.00/día'
  },
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'Volkswagen',
    'modelo': 'Jetta',
    'anio': '2021',
    'disponibilidad': 1,
    'precio': '\$90.00/día'
  },
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'Tesla',
    'modelo': 'Model 3',
    'anio': '2023',
    'disponibilidad': 1,
    'precio': '\$180.00/día'
  },
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'BMW',
    'modelo': 'Serie 3',
    'anio': '2022',
    'disponibilidad': 0,
    'precio': '\$210.00/día'
  },
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'Audi',
    'modelo': 'A4',
    'anio': '2021',
    'disponibilidad': 1,
    'precio': '\$195.00/día'
  },
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'Jeep',
    'modelo': 'Wrangler',
    'anio': '2023',
    'disponibilidad': 1,
    'precio': '\$160.00/día'
  },
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'Subaru',
    'modelo': 'Outback',
    'anio': '2022',
    'disponibilidad': 1,
    'precio': '\$130.00/día'
  },
  {
    'imageUrl': 'https://picsum.photos/330/200',
    'marca': 'Mercedes-Benz',
    'modelo': 'C-Class',
    'anio': '2023',
    'disponibilidad': 1,
    'precio': '\$220.00/día'
  }
];
  
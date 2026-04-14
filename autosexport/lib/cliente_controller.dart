import 'dart:convert';
import 'package:http/http.dart' as http;

/// Controller para consumir la API de clientes desde Render.
class ClienteController {
  /// URL pública de tu backend en Render
  final String baseUrl = 'https://alquilerdeautos.onrender.com/api/clientes';

  /// Método Future que devuelve la lista de clientes
  Future<List<Map<String, dynamic>>> obtenerClientes() async {
    try {
      final url = Uri.parse(baseUrl);

      print('--- INICIO DE PETICION ---');
      print('URL consultada: $url');

      final response = await http.get(url);

      print('Status code recibido: ${response.statusCode}');
      print('Body recibido desde la API:');
      print(response.body);

      if (response.statusCode != 200) {
        throw Exception(
          'Error al obtener los clientes. Código HTTP: ${response.statusCode}',
        );
      }

      final decoded = jsonDecode(response.body);

      print('Tipo de dato luego de jsonDecode: ${decoded.runtimeType}');

      late final List data;

      if (decoded is List) {
        data = decoded;
      } else if (decoded is Map<String, dynamic>) {
        if (decoded['clientes'] is List) {
          data = decoded['clientes'] as List;
        } else if (decoded['data'] is List) {
          data = decoded['data'] as List;
        } else {
          data = [decoded];
        }
      } else {
        throw Exception(
          'Formato inesperado de la respuesta: ${decoded.runtimeType}',
        );
      }

      print('Cantidad de elementos recibidos: ${data.length}');

      final List<Map<String, dynamic>> clientes = data.map<Map<String, dynamic>>((cliente) {
        return Map<String, dynamic>.from(cliente);
      }).toList();

      print('--- RECORRIDO DE CLIENTES ---');
      for (int i = 0; i < clientes.length; i++) {
        final cliente = clientes[i];
        print('Cliente #${i + 1}');
        print('id: ${cliente['id']}');
        print('nombre: ${cliente['nombre']}');
        print('email: ${cliente['email']}');
        print('telefono: ${cliente['telefono']}');
        print('-----------------------------');
      }

      print('--- FIN DE PETICION EXITOSA ---');

      return clientes;
    } catch (e) {
      print('Error en obtenerClientes: $e');
      return [];
    }
  }
}
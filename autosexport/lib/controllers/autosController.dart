import 'dart:convert';
import 'package:http/http.dart' as http;

class AutosController {

  final String baseUrl = 'http://192.168.80.53:6001/api/autos';
    

  // LISTA DE AUTOS
  Future<List<Map<String, dynamic>>> obtenerAutosDisponibles() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode != 200) {
      throw Exception('Error al obtener autos');
    }

    final decoded = jsonDecode(response.body);

    final List data =
        decoded is List ? decoded : decoded['autos'];

    return List<Map<String, dynamic>>.from(data);
  }

  // DETALLE AUTO
  Future<Map<String, dynamic>> obtenerDetalleAuto(int id) async {
    final url = Uri.parse('$baseUrl/$id');

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Error al obtener detalle');
    }

    final decoded = jsonDecode(response.body);

    return decoded as Map<String, dynamic>;
  }
}
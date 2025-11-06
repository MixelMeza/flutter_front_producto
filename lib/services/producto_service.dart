import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/producto.dart';

class ProductoService {
  // Configuración automática de URL según la plataforma
  static String get baseUrl {
    if (Platform.isAndroid) {
      // Para emulador de Android
      return 'http://10.0.2.2:8080/api/productos';
    } else {
      // Para iOS, Web, Windows, macOS, Linux
      return 'http://localhost:8080/api/productos';
    }
  }

  // Método GET - Obtener todos los productos
  Future<List<Producto>> getProductos() async {
    try {
      final response = await http.get(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Producto.fromJson(json)).toList();
      } else {
        throw Exception('Error al cargar productos: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // Método POST - Crear un nuevo producto
  Future<Producto> crearProducto(Producto producto) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(producto.toJsonForCreate()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Producto.fromJson(jsonData);
      } else {
        throw Exception('Error al crear producto: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // Método PUT - Actualizar un producto existente
  Future<Producto> actualizarProducto(Producto producto) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/${producto.id}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(producto.toJson()),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Producto.fromJson(jsonData);
      } else {
        throw Exception('Error al actualizar producto: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  // Método DELETE - Eliminar un producto
  Future<void> eliminarProducto(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Error al eliminar producto: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}
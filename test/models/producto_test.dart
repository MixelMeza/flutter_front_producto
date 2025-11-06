import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_crud/models/producto.dart';

void main() {
  group('Producto Model Tests', () {
    test('should create Producto from JSON correctly', () {
      // Arrange
      final Map<String, dynamic> json = {
        'id': 1,
        'nombre': 'Producto Test',
        'precio': 29.99,
        'stock': 10,
      };

      // Act
      final producto = Producto.fromJson(json);

      // Assert
      expect(producto.id, 1);
      expect(producto.nombre, 'Producto Test');
      expect(producto.precio, 29.99);
      expect(producto.stock, 10);
    });

    test('should convert Producto to JSON correctly', () {
      // Arrange
      final producto = Producto(
        id: 1,
        nombre: 'Producto Test',
        precio: 29.99,
        stock: 10,
      );

      // Act
      final json = producto.toJson();

      // Assert
      expect(json['id'], 1);
      expect(json['nombre'], 'Producto Test');
      expect(json['precio'], 29.99);
      expect(json['stock'], 10);
    });

    test('should convert Producto to JSON for create (without ID)', () {
      // Arrange
      final producto = Producto(
        nombre: 'Producto Test',
        precio: 29.99,
        stock: 10,
      );

      // Act
      final json = producto.toJsonForCreate();

      // Assert
      expect(json.containsKey('id'), false);
      expect(json['nombre'], 'Producto Test');
      expect(json['precio'], 29.99);
      expect(json['stock'], 10);
    });

    test('should handle double conversion from JSON correctly', () {
      // Arrange
      final Map<String, dynamic> json = {
        'id': 1,
        'nombre': 'Producto Test',
        'precio': 30, // Integer that should be converted to double
        'stock': 10,
      };

      // Act
      final producto = Producto.fromJson(json);

      // Assert
      expect(producto.precio, 30.0);
      expect(producto.precio, isA<double>());
    });
  });
}
class Producto {
  int? id;
  String nombre;
  double precio;
  int stock;

  Producto({
    this.id,
    required this.nombre,
    required this.precio,
    required this.stock,
  });

  // Constructor para crear desde JSON
  factory Producto.fromJson(Map<String, dynamic> json) {
    return Producto(
      id: json['id'] as int?,
      nombre: json['nombre'] as String,
      precio: (json['precio'] as num).toDouble(),
      stock: json['stock'] as int,
    );
  }

  // Método para convertir a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'precio': precio,
      'stock': stock,
    };
  }

  // Método para convertir a JSON sin ID (para creación)
  Map<String, dynamic> toJsonForCreate() {
    return {
      'nombre': nombre,
      'precio': precio,
      'stock': stock,
    };
  }

  @override
  String toString() {
    return 'Producto{id: $id, nombre: $nombre, precio: $precio, stock: $stock}';
  }
}
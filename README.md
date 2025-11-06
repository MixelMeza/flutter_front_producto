# Flutter CRUD Application

Una aplicación Flutter completa que implementa operaciones CRUD (Create, Read, Update, Delete) para gestionar productos usando HTTP requests.

## Características

- ✅ Lista de productos con interfaz intuitiva
- ✅ Crear nuevos productos
- ✅ Editar productos existentes
- ✅ Eliminar productos con confirmación
- ✅ Validación de formularios
- ✅ Manejo de errores y estados de carga
- ✅ Interfaz responsive y moderna

## Estructura del Proyecto

```
lib/
├── main.dart                          # Punto de entrada de la aplicación
├── models/
│   └── producto.dart                  # Modelo de datos Producto
├── services/
│   └── producto_service.dart          # Servicio HTTP para API REST
└── screens/
    ├── productos_screen.dart          # Pantalla de lista de productos
    └── formulario_producto_screen.dart # Pantalla de formulario (crear/editar)
```

## Dependencias

- **http**: Para realizar peticiones HTTP a la API REST
- **provider**: Para inyección de dependencias y gestión de estado

## Configuración de la API

La aplicación está configurada para conectarse a:
```
http://10.0.2.2:8080/api/productos
```

Esta dirección IP (10.0.2.2) es la dirección especial del emulador de Android para acceder al localhost de la máquina host.

### Para otros dispositivos:
- **Emulador de Android**: `http://10.0.2.2:8080/api/productos`
- **Dispositivo físico**: `http://[IP_DE_TU_COMPUTADORA]:8080/api/productos`
- **Emulador de iOS**: `http://localhost:8080/api/productos`

## API Endpoints esperados

La aplicación espera que la API tenga los siguientes endpoints:

- `GET /api/productos` - Obtener lista de productos
- `POST /api/productos` - Crear nuevo producto
- `PUT /api/productos/{id}` - Actualizar producto existente
- `DELETE /api/productos/{id}` - Eliminar producto

## Modelo de Datos

```json
{
  "id": 1,
  "nombre": "Producto Ejemplo",
  "precio": 29.99,
  "stock": 10
}
```

## Cómo ejecutar

1. Asegúrate de tener Flutter instalado
2. Clona o descarga este proyecto
3. Ejecuta `flutter pub get` para instalar las dependencias
4. Configura tu API backend en el puerto 8080
5. Ejecuta `flutter run` para iniciar la aplicación

## Funcionalidades implementadas

### 1. Lista de Productos (ProductosScreen)
- Muestra todos los productos en una lista
- Botón flotante para agregar nuevos productos
- Botón de eliminar en cada producto con confirmación
- Tap en un producto para editarlo
- Pull-to-refresh para recargar la lista
- Manejo de estados de carga y error

### 2. Formulario de Producto (FormularioProductoScreen)
- Formulario para crear y editar productos
- Validación completa de campos
- Campos: nombre, precio y stock
- Botones de guardar y cancelar
- Indicadores de carga durante las operaciones

### 3. Servicio HTTP (ProductoService)
- Implementa todas las operaciones CRUD
- Manejo de errores HTTP
- Serialización JSON automática
- Headers apropiados para las peticiones

### 4. Modelo de Datos (Producto)
- Clase con propiedades tipadas
- Métodos fromJson y toJson
- Manejo correcto de tipos nullable
- Método toString para debugging

## Arquitectura

La aplicación sigue una arquitectura limpia con separación de responsabilidades:

- **Models**: Definición de entidades de datos
- **Services**: Lógica de comunicación con APIs
- **Screens**: Interfaces de usuario y lógica de presentación
- **Provider**: Inyección de dependencias para servicios

## Próximas mejoras

- Implementar búsqueda y filtros
- Añadir paginación para listas grandes
- Implementar cache local
- Añadir tests unitarios y de widget
- Mejorar el diseño UI/UX

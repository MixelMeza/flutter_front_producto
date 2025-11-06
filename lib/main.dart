import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/producto_service.dart';
import 'screens/productos_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<ProductoService>(
          create: (_) => ProductoService(),
        ),
      ],
      child: MaterialApp(
        title: 'CRUD Productos',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const ProductosScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

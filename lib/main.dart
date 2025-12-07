import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const FinanzaProApp());
}

class FinanzaProApp extends StatelessWidget {
  const FinanzaProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FinanzaPro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Definimos una paleta de colores agradable (Verde para finanzas)
        primarySwatch: Colors.green,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          secondary: const Color(0xFF81C784),
        ),
        useMaterial3: true,
        // Tipografía base
        fontFamily: 'Roboto', 
      ),
      // Definimos la ruta inicial
      home: const HomeScreen(),
    );
  }
}

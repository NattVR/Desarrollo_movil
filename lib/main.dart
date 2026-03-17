import 'package:app_bonificacion_1/estudiante_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Estudiantes App',
      home: EstudianteScreen(),
    );
  }
}

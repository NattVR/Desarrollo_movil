import 'package:app_bonificacion_1/estudiantes.dart';
import 'package:flutter/material.dart';

class EstudianteScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _EstudianteScreenState();
}

class _EstudianteScreenState extends State<EstudianteScreen> {
  bool isLoading = false;
  List<Estudiantes> estudiantes = [];
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    fetchEstudiantes();
  }

  Future<void> fetchEstudiantes() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final data = await loadEstudiantes();
      setState(() {
        estudiantes = data;
        isLoading = false;
      });
    } catch (e){
      setState(() {
        errorMessage = 'Error al cargar estudiantes: $e';
        isLoading = false;
      });
    }
  }

  
  Future<List<Estudiantes>> loadEstudiantes() async {
    await Future.delayed(Duration(seconds: 2));

    return [
      Estudiantes(nombre: 'Juan', apellido: 'Perez', edad: 20, carrera: 'Ingenieria', semestre: 5),
      Estudiantes(nombre: 'Maria', apellido: 'Gonzalez', edad: 19, carrera: 'Medicina', semestre: 3),
      Estudiantes(nombre: 'Carlos', apellido: 'Lopez', edad: 21, carrera: 'Derecho', semestre: 7),
      Estudiantes(nombre: 'Ana', apellido: 'Martinez', edad: 22, carrera: 'Arquitectura', semestre: 8),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ESTUDIANTES'),),
      body: _buildHelper(),
    );
  }

  Widget _buildHelper(){
    if(isLoading){
      return Row(
        children: [
          CircularProgressIndicator(),
          SizedBox(width: 16,),
          Text('Cargando estudiantes...'),
        ],
      );
    }
    if(estudiantes.isEmpty){
      return Center(
        child: Text('No hay estudiantes disponibles'),
      );
    }

    if(errorMessage.isNotEmpty) {
      return Center (
        child: Text(errorMessage),
      );
    }

    return ListView.builder(
      itemCount: estudiantes.length,
      padding: EdgeInsets.all(16),
      itemBuilder: (_, index) {
        final estudiante = estudiantes[index];

        return Card(
          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          elevation: 4,
          shadowColor: Colors.deepPurpleAccent.withOpacity(0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            title: Text(
              '${estudiante.nombre} ${estudiante.apellido}',
              style: TextStyle(
                fontSize: 18, 
                fontWeight: FontWeight.bold,
                color: Colors.deepPurpleAccent)  
            ),
            subtitle: Column(
              children: [
                Text(estudiante.carrera,
                    style: TextStyle(
                      fontSize: 16, 
                      color: Colors.deepPurpleAccent)),      
                Text(
                  'Edad: ${estudiante.edad}, Semestre: ${estudiante.semestre}',
                  style: TextStyle(
                    fontSize: 14,
                    color: const Color.fromARGB(255, 96, 96, 96))),
              ],
            ),
            trailing: Icon(Icons.add_to_photos_outlined),
          ),
        );
      },
    );
  }
}
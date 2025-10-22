
import 'package:flutter/gestures.dart';

//Parte 1:Clase Persona
class Persona {
String nombre;
int edad;
// Constructor
Persona(this.nombre, this.edad);

Persona.defecto()
  : nombre ='Desconocido',
    edad= 0;

  factory Persona.fabrica(int edad){
    if (edad<=0){
      print("La edad es inválida");
      return Persona.defecto();
    }
    return Persona("Persona con edad:", edad);
  }

void mostrarInfo() {
print('Nombre: $nombre, Edad: $edad');


  }
}
//Parte 2: Clase Empleado

class Empleado extends Persona {
String puesto;
double salario;
Empleado(String nombre, int edad, this.puesto, this.salario) : super(nombre, edad);
void mostrarDetalles() {
print('Puesto: $puesto, Salario: \$${salario.toStringAsFixed(2)}');
}
  String tipoSalario(){
    if (salario < 1200) return 'bajo';
    if (salario <1700) return 'medio';
    return 'alto';
  }
  @override
  void mostrarInfo() {
  super.mostrarInfo(); 
  print('Puesto: $puesto, Salario: \$${salario.toStringAsFixed(2)}, tipo de salario: ${tipoSalario()}');
}
}
void main() {
  // persona usando el constructor normal
    Persona persona1 = Persona('Carlos', 19);
  persona1.mostrarInfo();
 // Persona con constructor por defecto
  Persona persona2 = Persona.defecto();
  persona2.mostrarInfo();
  // Persona con fábrica
  Persona persona3 = Persona.fabrica(-5); // edad inválida
  persona3.mostrarInfo();

 

  Persona persona4 = Persona.fabrica(30); // edad válida
  persona4.mostrarInfo();

  

  // --- Pruebas con Empleado ---
  // Instancia individual de Empleado
  Empleado empleado1 = Empleado('Lucía', 29, 'Programadora', 2500);
  empleado1.mostrarDetalles();
  print('Tipo de salario: ${empleado1.tipoSalario()}');



  // Lista de empleados
  List<Empleado> listaEmpleados = [
    Empleado('Ana', 25, 'Diseñadora', 1400),
    Empleado('Juan', 31, 'Analista', 1600),
    Empleado('Marta', 28, 'Testador', 1100),
    Empleado('Pedro', 35, 'Administrador', 1800),
    Empleado('Laura', 22, 'Soporte', 1000),
  ];

  // Recorrer la lista y mostrar detalles
  for (Empleado e in listaEmpleados) {
    e.mostrarDetalles();
    print('Tipo de salario: ${e.tipoSalario()}');
   
  }

  // --- Empleado usando mostrarInfo() sobrescrito ---
  Empleado empleado2 = Empleado('Sofía', 27, 'Jefa de Proyecto', 2700);
  empleado2.mostrarInfo(); // imprime toda la información de Persona + Empleado
}

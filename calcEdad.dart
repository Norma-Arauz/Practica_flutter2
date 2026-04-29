//Ejercicio 4: Calcula de edad de una persona

import 'dart:io';

//Clase principal
class Persona{
  
   //Metodo Principal
    void getEdad(){
      stdout.write('Digite su nombre: ');
      String name = stdin.readLineSync()!;

      stdout.write('Año de nacimiento: ');
      int year = int.parse(stdin.readLineSync()!);

      int age = DateTime.now().year - year;

      print('$name tiene $age años');
    }
}

//Funcion main
void main(){

  Persona().getEdad();
}
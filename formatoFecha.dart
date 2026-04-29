//Ejercicio 30: Formateador de fechas

import 'dart:io';

//Clase principal
class Fecha{

  String cambiar(String fecha){
    List m=[
    "",
    "Enero",
    "Febrero",
    "Marzo",
    "Abril"
    ];

    var p=fecha.split("-");

    return "${p[2]} de ""${m[int.parse(p[1])]} " "de ${p[0]}";

  }

}

//Funcion principal
void main(){

  stdout.write("Fecha: ");

  String f= stdin.readLineSync()!;

  print( Fecha().cambiar(f));

}
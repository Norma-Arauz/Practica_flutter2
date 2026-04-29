//Ejercicio 22: Dias transcurridos del año

import 'dart:io';

//Clase principal
class Dias{

  int calcular( DateTime f ){
    return f.difference( DateTime(f.year,1,1)).inDays;
  }
}

//Funcion principal
void main(){

  stdout.write( "Digite la Fecha con el formato AAAA-MM-DD: ");

  String fecha= stdin.readLineSync()!;

  DateTime f= DateTime.parse(fecha);

  print( Dias() .calcular(f) );

}
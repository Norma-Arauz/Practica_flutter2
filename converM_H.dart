//Ejercicio 25: Converso de minutos a horas

import 'dart:io';

//Clase principal
class Tiempo{

  String convertir(int min){
    return "${min~/60} horas " "${min%60} min";
  }
}

//Funcion principal
void main(){

  stdout.write( "Minutos: " );

  int m=int.parse( stdin.readLineSync()! );

  print( Tiempo().convertir(m) );

}
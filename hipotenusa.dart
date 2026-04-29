//Ejercicio 26: Calcular la hipotenusa

import 'dart:io';
import 'dart:math';

//Clase principal
class Hipotenusa{

//Metod principal
  double calc(a,b){
    return sqrt( a*a+b*b );
  }
}

//Funcion principal
void main(){

  stdout.write("Cateto A: ");
  double a= double.parse( stdin.readLineSync()! );

  stdout.write("Cateto B: ");
  double b= double.parse(stdin.readLineSync()!);

  print( Hipotenusa().calc(a,b));

}
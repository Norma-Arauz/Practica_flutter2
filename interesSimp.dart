//Ejercicio 21: Calculo del interes simple
//Formula = P* R *T

import 'dart:io';

//Clase principal
class InteresSimple{

  //Metodo principal
  double calcular( p,r,t ){
    return p*r*t;
  }

}

//funcion principal
void main(){
  
  InteresSimple i= InteresSimple();

  stdout.write("Capital: ");
  double p=  double.parse(stdin.readLineSync()! );

  stdout.write("Tasa: ");
  double r= double.parse( stdin.readLineSync()! );

  stdout.write("Tiempo: ");
  double t= double.parse( stdin.readLineSync()! );

  print( 'El Interes es: ${i.calcular(p,r,t)}');
}
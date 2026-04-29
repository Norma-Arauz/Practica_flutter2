//Ejercicio 29: Verificador de año bisiesto

import 'dart:io';

//Clase principal
class Bisiesto{

  bool esB(int a){
    return (a%4==0 && a%100!=0) || (a%400==0); }

}

//funcion principal
void main(){

  stdout.write("Año: ");

  int a=int.parse(stdin.readLineSync()!);

  print(Bisiesto().esB(a));

}
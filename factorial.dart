//Ejercicio 10: Factorial de un numero

import 'dart:io';

//Clase principal
class Factorial{

  int calcular(int n){

  int f=1;

  for(int i=1;i<=n; i++){f*=i;}
    return f;
  }
}

void main(){

  Factorial f=  Factorial();

  stdout.write('\n Digite un numero: ');
  int num = int.parse(stdin.readLineSync()!);

  print('\n ${f.calcular(num)}' );

}
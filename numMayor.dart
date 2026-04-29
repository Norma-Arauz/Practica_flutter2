//Ejercicio 18: Compara tres numeros y selecciona el mayor

import 'dart:io';
import 'dart:math';

//Clase principal
class NumeroMayor{

  int mayor(a,b,c){
    return max(a,max(b,c));
  }

}

//Funcion principal
void main(){

  NumeroMayor n=  NumeroMayor();

  stdout.write('\n Numero 1: ');
  int num1 = int.parse(stdin.readLineSync()!);

  stdout.write('\n Numero 2: ');
  int num2 = int.parse(stdin.readLineSync()!);

  stdout.write('\n Numero 3: ');
  int num3= int.parse(stdin.readLineSync()!);

  print('El numero mayor es: ${n.mayor(num1, num2, num3)}');
}
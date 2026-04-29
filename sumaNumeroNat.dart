//Ejercicio 11: Suma de numeros naturales
import 'dart:io';

//Clase principal
class SumaNaturales {

  int sumar(int n){

  int suma=0;

  for(int i=1;i<=n;i++){
    suma+=i;
  }

  return suma;
}

}

//Funcion Principal
void main(){

  SumaNaturales sum= SumaNaturales();

  stdout.write('\n Ingresa un numero: ');
  int num = int.parse(stdin.readLineSync()!);

  print('\n El resultado de la suma es: ${sum.sumar(num)}');

}
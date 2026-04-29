//Ejercicio 12 :Tabla de Multiplicar

import 'dart:io';

//Clase principal
class TablaMultiplicar{

  void multiplicar(int n){

    for(int i=1;i<=12;i++){
      stdout.write("\n $n x $i = ${n*i}");
    }
  }
  }

//funcion principal
void main(){

  TablaMultiplicar t= TablaMultiplicar();

  stdout.write('\n Ingresa un numero: ');
  int val = int.parse(stdin.readLineSync()!);

  t.multiplicar(val);
}
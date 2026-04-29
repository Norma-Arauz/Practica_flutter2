//Ejercicio 3: Verifica si un numero es par o impar

import 'dart:io';

//Clase principal
class OperacionBasica{

  //Metodo Principal
  void verificarParImpar(){
    stdout.write('Digite el numero: ');
    int num = int.parse(stdin.readLineSync()!);

    print(num % 2 == 0 ? 'El $num es par' : '$num es Impar');
  }
}

//Funcion main
void main(){

  //Instanciacion
  OperacionBasica().verificarParImpar();
}
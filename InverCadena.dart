//Ejercicio 13: inversion de cadena

import 'dart:io';

//Clase principal
class InvertirCadena{

  String invertir(String txt){
    return txt.split("").reversed.join();
  }
}

//Funcion principal
void main(){

  InvertirCadena cad =  InvertirCadena();

  stdout.write('\n Ingresa una frase: ');
  String frase = stdin.readLineSync()!;

  print('\n Su frase invertida es ${cad.invertir(frase)}');

}
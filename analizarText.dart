//Ejercicio 27: Analizador de texto

import 'dart:io';

//Clase principal
class Texto{

  int palabras(String f ){
    return f.split(" ").length;
  }
}

//Funcion principal
void main(){

  stdout.write("Frase: ");

  String f=stdin.readLineSync()!;

  print( Texto().palabras(f));

}
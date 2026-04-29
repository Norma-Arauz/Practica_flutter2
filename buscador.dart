//Ejercicio 24: Buscador de elementos

import 'dart:io';

//Clase principal
class Buscador{

  bool existe(List l,item){
    return l.contains(item);
  }
}

//Funcion principal
void main(){

  List lista=[ "Pan", "Leche","Cafe" ];

  stdout.write("Buscar: " );

  String x= stdin.readLineSync()!;

  print( Buscador().existe(lista,x)
  );

}
//Ejercicio 19: Generador de Email

import 'dart:io';

//Clase principal
class GeneradorEmail{

//Metodo principal
  String crear(nombre, dominio ){
    return "$nombre@$dominio";
  }
}

void main(){

  GeneradorEmail g= GeneradorEmail();

  stdout.write('\n Ingresa un nombre: ');
  String name = stdin.readLineSync()!;

  stdout.write('\n Ingresa un dominio: ');
  String dom = stdin.readLineSync()!;

  print('\n Su Correo es ${g.crear(name, dom)}');

}
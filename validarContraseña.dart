//Ejercicio 20: Validacion de contraseña

import 'dart:io';

//Clase principal
class Password{

  bool validar(String p ){
    return p.length>=8;
    }
}

void main(){

  Password p= Password();

  stdout.write('\n Ingresa una contraseña: ');
  String contra = stdin.readLineSync()!;

  print('\n Su contraseña  es Valida: ${p.validar(contra)}');

}
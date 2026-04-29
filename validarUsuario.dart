//Ejercicio 8: Validacion del usuario

//Clase principal
import 'dart:io';

class Usuario{
  late String nameU, passWord, cadena1, cadena2;

  //Metodo principal
  void compararCadena(){
    if (nameU == cadena1) {
        stdout.write('El nombre de usuario coincide \n');
    }else{stdout.write('El nombre de usuario no coincide \n');}

    if(passWord == cadena2){
        stdout.write('La contraseña coincide \n');
    }else{stdout.write('La contraseña no coincide \n');}
  }
}

//Funcion principal
void main(){

  //Instanciacion
  Usuario us1 = Usuario();

  stdout.write('Digite el nombre de usuario: ');
  us1.nameU = stdin.readLineSync()!;
  stdout.write('Digite la contraseña: ');
  us1.passWord = stdin.readLineSync()!;

  //Cadenas con las que se comparara
  stdout.write('Digite la cadena 1: ');
  us1.cadena1 = stdin.readLineSync()!;
  stdout.write('Digite la cadena 2: ');
  us1.cadena2 = stdin.readLineSync()!;

  //Llamada al metodo
  us1.compararCadena();
}
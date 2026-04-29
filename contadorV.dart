//Ejercicio 14: Contador de vocales

import 'dart:io';

//Clase principal
class ContadorVocales{

  int contar(String txt){
  int c=0;

  for(int i=0;i<txt.length;i++){
    if("aeiouAEIOU".contains(txt[i])){
      c++;
    }
  }
  return c;
  }
}

void main(){

  ContadorVocales conV=  ContadorVocales();

  stdout.write('\n Ingresa una frase: ');
  String frase = stdin.readLineSync()!;

  print('\n La cantidad de vocales en su frase es ${conV.contar(frase)}');

}
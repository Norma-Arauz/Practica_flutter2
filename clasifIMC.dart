//Ejercicio 17: Clasificacion de indice de masa corporal

import 'dart:io';

//Clase principal
class IMC{

  String clasificar(peso, altura ){

    double imc= peso/(altura*altura);

    if(imc<18.5)
      return "Bajo peso";
    else if(imc<25)
      return "Normal";
    else  if(imc<30)
      return "Sobrepeso";
    else
      return "Obesidad";
  }
}

//Funcion Principal
void main(){

  IMC i=IMC();

  stdout.write('\n Ingresa su peso: ');
  double peso= double.parse(stdin.readLineSync()!);

  stdout.write('\n Ingresa su altura: ');
  double alt = double.parse(stdin.readLineSync()!);

  print('\n Su clasificacion es:  ${i.clasificar(peso,alt)}');

}
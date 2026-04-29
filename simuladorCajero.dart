//Ejercicio 28: simulador de cajero

import 'dart:io';

//Clase principal
class Cajero{

  double saldo;

  Cajero(this.saldo);

  String retirar(double m){
    if(m>saldo){
      return "Sin saldo";
    }

    saldo-=m;

    return"Saldo: $saldo";
  }
}

//Funcion principal
void main(){

  stdout.write("Saldo inicial: ");

  double s= double.parse(stdin.readLineSync()!);

  Cajero c= Cajero(s);

  stdout.write( "Retiro: ");

  double r=double.parse(stdin.readLineSync()!);

  print(c.retirar(r));

}
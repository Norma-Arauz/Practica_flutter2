//Ejercicio 15: conversor de moneda

import 'dart:io';

//Clase principal
class ConversorMoneda{

  double tasa=36.5;

  double convertir(double dolares ){
      return dolares*tasa;
  }
}

void main(){

  ConversorMoneda c= ConversorMoneda();

  stdout.write('\n Ingresa la cantidad: ');
  double dol = double.parse(stdin.readLineSync()!);

  print('\n La cantidad en dolares es ${c.convertir(dol)}');

}
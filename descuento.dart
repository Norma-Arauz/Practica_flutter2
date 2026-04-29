//Ejercicio 5: Se aplica un descuento del 15%

import 'dart:io';

class Store{

  //Metodo principal
  void procesarCompra(){
    stdout.write('Digite el precio: ');
    double price = double.parse(stdin.readLineSync()!);
    double desc = price * 0.15;
    
    print('Total a pagar: \$${price - desc}');
  }
}

//Funcion principal
void main(){
  Store().procesarCompra();
  }
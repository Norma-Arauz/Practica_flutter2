//Ejercicio 1Calculadora de area de circulo
import 'dart:io';
import 'dart:math';

class Circulo{
  
  void calcularArea(){
    //Solicitar el valor a consola
    stdout.write('Digite el radio: ');
    
    double? radio = double.tryParse(stdin.readLineSync()!);
    if(radio != null){
      double area = pi * pow(radio,2);
      print('El area es: ${area.toStringAsFixed((2))}');
    }
  }
}

//Funcion principal
void main(){
  //Instanciacion de la clase
  Circulo().calcularArea();
}
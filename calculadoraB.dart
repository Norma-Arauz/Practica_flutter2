//Ejercicio 7: calculadora de operaciones
//aritmeticas basicas

//Clase principal
import 'dart:io';

class OperacionAritmeticasB{
  //Constructor
  late int num1,num2;

  //Metodo sumar
  int suma(){ return num1 + num2; }

  //Metodo restar
  int restar(){return num1 - num2;}

  //Metodo multiplicar
  int multi(){return num1 * num2;}

  //Metodo dividir
  double division(){return num1/num2;}
}
//Funcion menu
int menu(){
  print('---- Bienvenido a tu calculadora ------');
  print('|    1.Sumar                          |');
  print('|    2.Restar                         |');
  print('|    3.Multiplicar                    |');
  print('|    4.Dividir                        |');
  print('|    0.Salir                          |');
  print('---------------------------------------');
  int opc = int.parse(stdin.readLineSync()!);

  return opc;
}

//Funcion principal
void main(){
  
  var operacion = OperacionAritmeticasB();
  
  print('\n Ingrese los siguientes valores: \n');
  stdout.write('Valor 1:');
  operacion.num1 = int.parse(stdin.readLineSync()!);

  stdout.write('Valor 2: ');
  operacion.num2 = int.parse(stdin.readLineSync()!);

  print("\n");

  int opcion = menu();

  switch(opcion){
    case 1: int result = operacion.suma();
            print('El resultado de la suma es $result ');
            break;

    case 2: int result = operacion.restar();
            print('El resultado de la suma es $result ');
            break;

    case 3: int result = operacion.multi();
            print('El resultado de la suma es $result ');
            break;

    case 4: double result = operacion.division();
            print('El resultado de la suma es $result ');
            break;

    case 0: print('saliendo del menu ');
            break;

    default: print('Opcion no valida');
            break;
  }
}
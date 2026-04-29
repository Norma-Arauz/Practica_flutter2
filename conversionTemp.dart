//Ejercicio 2: conversion celsius a
//farenheit

import 'dart:io';

//Clase principal
class Termostato{

  //Metodo principal
  void converCelsiusFar(){
    print('Digite los siguientes datos:');
    stdout.write('\n Celsius: ');

    double cels = double.parse(stdin.readLineSync()!);
    double faren = (cels * 9 / 5) +32;
    print('$cels °C es igual a $faren °F');
  }
}

//Funcion Main
void main(){

  //Intanciacion
  Termostato().converCelsiusFar();
}
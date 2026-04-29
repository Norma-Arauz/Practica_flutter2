//Ejercicio 6: Calcular el promeio 
//de tres notas

//Clase principal
import 'dart:io';

class NotasPromedio{
  
  //Metodo principal
  double calcularPromedio(){
    print("'Digite los siguientes datos: \n");
    stdout.write('Nota 1: ');
    int note1 = int.parse(stdin.readLineSync()!);

    stdout.write('Nota 2: ');
    int note2 = int.parse(stdin.readLineSync()!);

    stdout.write('Nota 3: ');
    int note3 = int.parse(stdin.readLineSync()!);

    return (note1 + note2 + note3)/3;
    }
}

//Funcion main
void main(){
  double prom = NotasPromedio().calcularPromedio();

  print("\n Su promedio es de $prom %");
}
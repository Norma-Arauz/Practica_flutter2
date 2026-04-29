//Ejercicio 23: Lista de tareas

import 'dart:io';

//Clase principal
class Tareas{

  List<String> lista=[];

  void agregar(String t){
    lista.add(t);
  }

  void mostrar(){
    print('\n Lista de Pendientes: \n');
    for(var x in lista){
      print(x);
    }
  }
}

void main(){

  Tareas t=Tareas();

  for(int i=1;i<=3;i++){
    stdout.write("Tarea $i: " );
    t.agregar(stdin.readLineSync()! );
  }

  t.mostrar();

}
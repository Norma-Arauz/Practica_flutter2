//Ejercicio 9: determinar el nombre del dia 
//segun un numero
import 'dart:io';

//Clase principal
class Dia{

  void weeDay(){
    stdout.write('Digite el un numero del 1 al 7 \n');
    int day = int.parse(stdin.readLineSync()!);

    switch(day){
      case 1: print('Hoy es lunes \n');
              break;
      case 2: print('Hoy es Martes \n');
              break;
      case 3: print('Hoy es Miercoles \n');
              break;
      case 4: print('Hoy es Jueves \n');
              break;
      case 5: print('Hoy es Viernes \n');
              break;
      case 6: print('Hoy es Sabado \n');
              break;
      case 7: print('Hoy es Domigo \n');
              break;
      default: print('Numero incorrecto  \n');
              break;
    }
  }
}

//Funcion principal
void main(){
  Dia().weeDay();
}
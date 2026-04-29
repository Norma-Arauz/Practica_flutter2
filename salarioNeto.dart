//Ejercicio 16: Calculo de salario neto 
import 'dart:io';

//Variables globales
late double inssLaboral;
late double rentaNetaM;
late double rentaNetaA;
late double irAnual;
late double salarioNeto;
late double totalDeducciones;
late double salarioBruto;
late double irMensual;

void main(){
  print('-------------------------------------');
  print(' CALCULADORA DE SALRIO NETO (DGI NI) ');
  print('-------------------------------------');

  //Captura de los datos
print('\n      Digite los siguiente datos: \n');

String codEmpleado = leerEntrada(' Carnet: ');
String nameEmpleado = leerEntrada(' Nombres: ');
String lastNameEmp = leerEntrada(' Apellido: ');
String cargoEmp = leerEntrada(' Cargo: ');
salarioBruto = leerSalario();

//Realizacion del calculo
calculoSalario();

// Resumen de datos
print('\n|----------------------------------------|');
print('|        RESUMEN DE PAGO                 |');
print('|----------------------------------------|');
print('|  ■ Trabajador: $nameEmpleado $lastNameEmp  |');
print('|  ■ Código de Trabajaor: $codEmpleado       |');
print('|  ■ Cargo: $cargoEmp                        |');
print('----------------------------------------|');
print('|                                       |');
print('|  ■ Salario Bruto: ${formatearMoneda(salarioBruto)} |');
print('|  ■ Deducción Inss (7%): ${formatearMoneda(inssLaboral)} |');
print('|  ■ Retención IR: ${formatearMoneda(irMensual)} |');
print('|  ■ TotalDeducciones: ${formatearMoneda(totalDeducciones)} |');
print('|-------------------------------------- |');
print('|                                       |');
print('|  ■ TOTAL A PAGAR:  ${formatearMoneda(salarioNeto)}');
print('|-------------------------------------- |');
print('|                                       |');
print('| \n Presiona Enter para salir ....');
stdin.readLineSync();
}

//Lee la cadena ingresada por consola y valida que no este vacia
String leerEntrada(String etiqueta){
  while(true){
    stdout.write(etiqueta);
    String? entrada = stdin.readLineSync();

    if(entrada !=null && entrada.trim().isNotEmpty){
      return entrada.trim();
    }
    print('\n ! Este campo es obligatorio ¡');

  }
}

//Lee el salario ingresado desde consola y valida que sea un numero positivo
double leerSalario(){
  while(true){
    stdout.write('Salario Mensula (C\$): ');
    String? entrada =stdin.readLineSync();

    if(entrada!=null){
      double? valor = double.tryParse(entrada);
      if(valor != null && valor > 0){
        return valor;
      }
    }
    print('\n ! Ingrese un salario numerico valido y mayor a cero ¡');
  }
}

//Calcula los datos para el salario
void calculoSalario(){

  //Calculo del inss (7%)
  inssLaboral = salarioBruto * 0.07;

  //Base disponible mensual
  rentaNetaM = salarioBruto - inssLaboral;

  //Proyeccion anual para el calculo del ir
  rentaNetaA = rentaNetaM *12;

  //Calculo del ir anual segun la tabla DGI
  irAnual = CalcularIRAnual(rentaNetaA);

  //Retencion ir mensual
  irMensual = irAnual /12;

  //Salario Neto
  salarioNeto = rentaNetaM - irMensual;

  //Total deducciones
  totalDeducciones = inssLaboral + irMensual;
}

//Calculo el IR anual
double CalcularIRAnual(double rentaAnual){
  double impuestoBase = 0;
  double porcentaje =0;
  double exceso =0;

  if(rentaAnual <=100000){
    return 0;
  }else if(rentaAnual <= 200000){
    impuestoBase = 0;
    porcentaje = 0.15;
    exceso = 100000;
  }else if(rentaAnual <=350000){
    impuestoBase= 15000;
    porcentaje = 0.20;
    exceso = 200000;
  }else if(rentaAnual <= 500000){
    impuestoBase= 45000;
    porcentaje = 0.25;
    exceso = 350000;
  }else {
    impuestoBase= 82500;
    porcentaje = 0.30;
    exceso = 500000;
  }

  return impuestoBase+ ((rentaAnual - exceso) * porcentaje);
}

//Formatea un numero como modena de nicaragua con 2 decimales
String formatearMoneda(double monto){
  return 'C\$' + monto.toStringAsFixed(2);
}
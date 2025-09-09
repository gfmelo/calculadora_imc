import 'dart:io';

import 'package:calculadora_imc/calculadora_imc.dart' as calculadora_imc;
import 'package:calculadora_imc/class/pessoa.dart';

void main(List<String> arguments) {
  Pessoa pessoa = Pessoa();

  print("Digite o seu nome:");
  pessoa.Nome = stdin.readLineSync()!; // corrigido

  print("Digite a sua altura (em metros, ex: 1.75):");
  pessoa.Altura = double.parse(stdin.readLineSync()!);

  print("Digite o seu peso (em kg, ex: 70.5):");
  pessoa.Peso = double.parse(stdin.readLineSync()!);

  print("\nResultado para ${pessoa.Nome}:");
  print(calculadora_imc.calcularIMC(pessoa));
}

import 'package:calculadora_imc/class/pessoa.dart';

int calculate() {
  return 6 * 7;
}

String calcularIMC(Pessoa pessoa) {
  if (pessoa.Altura <= 0) {
    return "Altura Inválida";
  }

  if (pessoa.Peso <= 0) {
    return "Peso Inválido";
  }

  if (pessoa.Nome.isEmpty) {
    return "Informe um Nome";
  }

  var imc = pessoa.Peso / (pessoa.Altura * 2);

  switch (imc) {
    case < 16:
      return "${pessoa.Nome} seu IMC é $imc que indica Magreza grave";
    case >= 16 && < 17:
      return "${pessoa.Nome} seu IMC é $imc que indica Magreza moderada";
    case >= 17 && < 18.5:
      return "${pessoa.Nome} seu IMC é $imc que indica Magreza leve";
    case >= 18.5 && < 25:
      return "${pessoa.Nome} seu IMC é $imc que indica que você está Saudável";
    case >= 25 && < 30:
      return "${pessoa.Nome} seu IMC é $imc que indica que você tem Sobrepeso";
    case >= 30 && < 35:
      return "${pessoa.Nome} seu IMC é $imc que indica Obesidade grau I";
    case >= 35 && < 40:
      return "${pessoa.Nome} seu IMC é $imc que indica Obesidade grau II (severa)";
    case >= 40:
      return "${pessoa.Nome} seu IMC é $imc que indica Obesidade grau III (mórbida)";
    default:
      return "Valor inválido";
  }
}

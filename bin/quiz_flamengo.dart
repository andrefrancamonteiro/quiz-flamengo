import 'dart:io';

import 'package:quiz_flamengo/perguntas.dart';
import 'package:quiz_flamengo/quiz_flamengo.dart';

void main() {
  mostrarBoasVindas();
  String nome = lerNome();
  print('\nBora, $nome! Vamos começar. Uma vez Flamengo...');

  for (int i = 0; i < perguntas.length; i++) {
    Pergunta pergunta = perguntas[i];
    mostrarPergunta(i + 1, perguntas.length, pergunta);

    stdout.write('Sua resposta: ');
    String resposta = (stdin.readLineSync() ?? '').trim().toUpperCase();

    if (resposta == pergunta.correta) {
      print('✅ Golaço, $nome! Resposta certa!');
    } else {
      print('❌ Errou! A resposta correta era ${textoCorreto(pergunta)}.');
    }
  }
}

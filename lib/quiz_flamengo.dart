import 'dart:io';

import 'perguntas.dart';

const List<String> letras = ['A', 'B', 'C', 'D'];

void mostrarBoasVindas() {
  print('==============================================');
  print('     🔴⚫  QUIZ DO MENGÃO  ⚫🔴');
  print('==============================================');
  print('Bem-vindo, rubro-negro! Será que você conhece');
  print('mesmo a história do Mais Querido do Brasil?');
  print('');
}

String lerNome() {
  while (true) {
    stdout.write('Qual é o seu nome? ');
    String nome = (stdin.readLineSync() ?? '').trim();
    if (nome.isNotEmpty) {
      return nome;
    }
    print('Digite seu nome para começar!');
  }
}

void mostrarPergunta(int numero, int total, Pergunta pergunta) {
  print('');
  print('Pergunta $numero de $total');
  print(pergunta.enunciado);
  for (int i = 0; i < pergunta.alternativas.length; i++) {
    print('  ${letras[i]}) ${pergunta.alternativas[i]}');
  }
}

String textoCorreto(Pergunta pergunta) {
  int indice = letras.indexOf(pergunta.correta);
  return '${pergunta.correta}) ${pergunta.alternativas[indice]}';
}

String lerResposta() {
  while (true) {
    stdout.write('Sua resposta: ');
    String resposta = (stdin.readLineSync() ?? '').trim().toUpperCase();
    if (letras.contains(resposta)) {
      return resposta;
    }
    if (resposta.isEmpty) {
      print('Você não respondeu! Digite A, B, C ou D.');
    } else {
      print('"$resposta" não é uma alternativa válida. Digite A, B, C ou D.');
    }
  }
}

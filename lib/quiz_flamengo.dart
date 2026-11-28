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

String mensagemFinal(String nome, int acertos, int total) {
  double percentual = acertos / total;
  if (percentual == 1) {
    return 'GABARITOU, $nome! Você é Flamengo até morrer!';
  } else if (percentual >= 0.7) {
    return 'Mandou bem, $nome! Torcedor raiz de arquibancada.';
  } else if (percentual >= 0.4) {
    return 'Dá pra melhorar, $nome. Hora de rever uns jogos antigos!';
  } else {
    return 'Ih, $nome... tem certeza que é rubro-negro?';
  }
}

bool querJogarNovamente() {
  while (true) {
    stdout.write('\nQuer jogar novamente? (S/N): ');
    String resposta = (stdin.readLineSync() ?? '').trim().toUpperCase();
    if (resposta == 'S') return true;
    if (resposta == 'N') return false;
    print('Digite S para sim ou N para não.');
  }
}

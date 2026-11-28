import 'dart:io';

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

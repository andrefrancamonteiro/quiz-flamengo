import 'package:quiz_flamengo/perguntas.dart';
import 'package:quiz_flamengo/quiz_flamengo.dart';

void main() {
  mostrarBoasVindas();
  String nome = lerNome();
  print('\nBora, $nome! Vamos começar. Uma vez Flamengo...');

  int acertos = 0;

  for (int i = 0; i < perguntas.length; i++) {
    Pergunta pergunta = perguntas[i];
    mostrarPergunta(i + 1, perguntas.length, pergunta);
    String resposta = lerResposta();

    if (resposta == pergunta.correta) {
      acertos++;
      print('✅ Golaço, $nome! Resposta certa!');
    } else {
      print('❌ Errou! A resposta correta era ${textoCorreto(pergunta)}.');
    }
  }

  print('\n==============================================');
  print('$nome, você acertou $acertos de ${perguntas.length} perguntas.');
  print(mensagemFinal(nome, acertos, perguntas.length));
  print('==============================================');
}

import 'package:quiz_flamengo/perguntas.dart';
import 'package:quiz_flamengo/quiz_flamengo.dart';

void main() {
  mostrarBoasVindas();
  String nome = lerNome();
  print('\nBora, $nome! Vamos começar. Uma vez Flamengo...');

  List<int> pontuacoes = [];

  do {
    List<Pergunta> rodada = List.of(perguntas)..shuffle();
    int acertos = 0;

    for (int i = 0; i < rodada.length; i++) {
      Pergunta pergunta = rodada[i];
      mostrarPergunta(i + 1, rodada.length, pergunta);
      String resposta = lerResposta();

      if (resposta == pergunta.correta) {
        acertos++;
        print('Golaço, $nome! Resposta certa!');
      } else {
        print('Errou! A resposta correta era ${textoCorreto(pergunta)}.');
      }
    }

    print('\n==============================================');
    print('$nome, você acertou $acertos de ${rodada.length} perguntas.');
    print(mensagemFinal(nome, acertos, rodada.length));
    print('==============================================');

    pontuacoes.add(acertos);
  } while (querJogarNovamente());

  print('\nRanking das suas partidas:');
  List<int> ordenadas = List.of(pontuacoes)..sort((a, b) => b.compareTo(a));
  for (int i = 0; i < ordenadas.length; i++) {
    print('  ${i + 1}º lugar: ${ordenadas[i]} de ${perguntas.length}');
  }
  print('\nValeu, $nome! Saudações rubro-negras!');
}

/// Representa uma pergunta do quiz.
class Pergunta {
  final String enunciado;
  final List<String> alternativas; // sempre 4: A, B, C e D
  final String correta; // letra da alternativa correta

  const Pergunta(this.enunciado, this.alternativas, this.correta);
}

/// Lista com todas as perguntas do quiz.
const List<Pergunta> perguntas = [
  Pergunta('Em que ano o Clube de Regatas do Flamengo foi fundado?', [
    '1911',
    '1912',
    '1895',
    '1902',
  ], 'C'),
  Pergunta('Quem é o maior artilheiro da história do Flamengo?', [
    'Zico',
    'Romário',
    'Gabigol',
    'Bebeto',
  ], 'A'),
  Pergunta('Contra qual time o Flamengo venceu o Mundial de 1981, em Tóquio?', [
    'Real Madrid',
    'Liverpool',
    'Barcelona',
    'Milan',
  ], 'B'),
  Pergunta('Em que ano o Flamengo conquistou sua primeira Libertadores?', [
    '1978',
    '1983',
    '1992',
    '1981',
  ], 'D'),
  Pergunta(
    'Quem marcou os dois gols da virada contra o River Plate na final da Libertadores de 2019?',
    ['Bruno Henrique', 'Arrascaeta', 'Gabigol', 'Everton Ribeiro'],
    'C',
  ),
  Pergunta(
    'Quem era o técnico do Flamengo na conquista da Libertadores de 2019?',
    ['Jorge Jesus', 'Dorival Júnior', 'Tite', 'Renato Gaúcho'],
    'A',
  ),
  Pergunta('Qual é o mascote do Flamengo?', [
    'Leão',
    'Galo',
    'Porco',
    'Urubu',
  ], 'D'),
  Pergunta('Em que bairro do Rio de Janeiro fica a sede social do Flamengo?', [
    'Laranjeiras',
    'Gávea',
    'São Januário',
    'Maracanã',
  ], 'B'),
];

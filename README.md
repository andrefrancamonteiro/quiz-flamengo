# Quiz do Mengão

Jogo de perguntas e respostas sobre o **Clube de Regatas do Flamengo**, feito em **Dart** com execução no terminal.

## 👥 Integrantes

- André França Monteiro

**Trilha:** Trilha Mobile

**ATENÇÃO: SE O QUIZ NÃO RODAR, APAGUE O ARQUIVO DENTRO DA PASTA /TEST E RODE NOVAMENTE**

## 🎮 Sobre o quiz

O tema escolhido foi o **Flamengo**. O quiz tem **8 perguntas** sobre a história do clube: fundação, ídolos, títulos e curiosidades. Cada pergunta tem quatro alternativas (A, B, C e D), e só uma está correta.

Como funciona:

1. O jogo mostra uma mensagem de boas-vindas e pergunta o nome do jogador.
2. As perguntas aparecem uma de cada vez, com as quatro alternativas.
3. O jogador digita a letra da resposta (maiúscula ou minúscula).
4. O jogo diz se a resposta está certa. Quando está errada, mostra a alternativa correta.
5. No final aparece a pontuação (ex.: `6 de 8 perguntas`) e uma mensagem que muda conforme o desempenho.

### Exemplo de pergunta

```
Pergunta 3 de 8
Contra qual time o Flamengo venceu o Mundial de 1981, em Tóquio?
  A) Real Madrid
  B) Liverpool
  C) Barcelona
  D) Milan
Sua resposta: b
✅ Golaço, Ana! Resposta certa!
```

### Funcionalidades extras

- 🔀 As perguntas são embaralhadas a cada partida.
- 🔁 O jogador pode escolher jogar novamente.
- 🏅 No final aparece um ranking com as pontuações das partidas jogadas.

## ▶️ Como executar

É preciso ter o Dart instalado.

```bash
git clone https://github.com/andrefrancamonteiro/quiz-flamengo.git
cd quiz-flamengo
dart run
```

Conceitos de Dart usados:

- **Listas:** as perguntas ficam em uma `List<Pergunta>`.
- **Repetição:** um `for` percorre as perguntas, `while` repete a leitura enquanto a resposta for inválida, e `do-while` controla o "jogar novamente".
- **Condicionais:** `if/else` verifica a resposta e escolhe a mensagem final.
- **Funções:** cada parte do jogo fica em uma função separada no `lib`.
- **Entrada de dados:** `stdin.readLineSync()`.

## 🤖 Uso de Inteligência Artificial

**Como a IA ajudou:**
- Sugeriu os passos para criar o projeto com `dart create` e ligar ao GitHub.
- Ajudou a organizar o código em `bin` e `lib`.
- Sugeriu uma primeira versão das perguntas e das funções de validação.

**O que adaptamos:**
- Mudanças de algumas perguntas;
- Fiz todo o menu principal e link entre os arquivos para puxar as perguntas.

**Como verificamos o resultado:**
- Conferi as respostas das perguntas em fontes sobre a história do Flamengo.
- Testei o quiz várias vezes com `dart run`, testando cada item da tabela de testes acima.

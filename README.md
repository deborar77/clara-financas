# Clara Finanças

**Participante:** Débora Rodrigues dos Santos  
**Desafio 3 — Meu Gerenciador Financeiro | Mais Robotic**

Aplicação educacional de terminal em Dart para cadastrar receitas e despesas, consultar e filtrar movimentações, excluir por ID e calcular saldo e gastos por categoria.

## Executar

Instale o SDK Dart 3 (https://dart.dev/get-dart), extraia ou clone o repositório e abra o terminal na pasta do projeto.

```sh
dart pub get
dart run
```

## Arquitetura

- `bin/clara_financas.dart`: menu, entrada com stdin e tratamento de erros.
- `lib/clara_financas.dart`: classe Movimentacao, enum Tipo e classe Gerenciador.
- `test/verificacao.dart`: verificações automatizadas sem dependências externas.
- `pubspec.yaml`: configuração do pacote.

A aplicação usa List para movimentações, Map para agrupar despesas, IDs sequenciais e valores em centavos inteiros. O resumo simula carregamento com Future, async, await e Future.delayed. Os dados são mantidos em memória e descartados ao sair. Não utiliza Flutter, banco de dados ou APIs.

## Testes

```sh
dart analyze
dart run test/verificacao.dart
```

Exemplo de demonstração: receita de R$ 1500,00; despesas de R$ 250,50 e R$ 49,50 na categoria Alimentação. Saldo esperado R$ 1200,00. Após remover a despesa de R$ 250,50, saldo esperado R$ 1450,50.

## Uso de inteligência artificial

O ChatGPT auxiliou na elaboração da arquitetura, código, documentação e testes. A participante deve revisar e compreender o código e demonstrar sua execução no vídeo. A execução efetiva ainda depende de validação com o SDK Dart.

Projeto fictício, sem dados financeiros reais.

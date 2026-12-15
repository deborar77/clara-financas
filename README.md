# Clara Finanças

**Participante:** Débora Rodrigues dos Santos  
**Desafio 3 — Meu Gerenciador Financeiro | Mais Robotic**  
**Trilha:** Desenvolvimento Mobile

## Sobre o projeto

O Clara Finanças é um gerenciador financeiro educacional desenvolvido em Dart para execução no terminal. Permite cadastrar receitas e despesas, consultar e filtrar movimentações, remover registros pelo identificador e acompanhar o saldo e os gastos por categoria.

O projeto utiliza dados fictícios e mantém as movimentações em memória durante a execução. Ao encerrar o programa, os registros da sessão são descartados.

## Funcionalidades

- Cadastro de receitas e despesas com identificador único, descrição, valor e categoria.
- Consulta de todas as movimentações.
- Filtro por tipo de movimentação ou categoria.
- Remoção de movimentações pelo identificador.
- Cálculo do total de receitas, despesas e saldo disponível.
- Agrupamento das despesas por categoria.
- Validação de valores positivos com até duas casas decimais e rejeição de descrições ou categorias vazias.
- Tratamento de opções inválidas e identificadores inexistentes.

## Tecnologias e conceitos de Dart

- Dart SDK 3.
- Orientação a objetos com as classes `Movimentacao` e `Gerenciador`.
- `List` para armazenar as movimentações e `Map` para agrupar despesas por categoria.
- Funções, condicionais, estruturas de repetição e tratamento de exceções com `try/catch`.
- Programação assíncrona com `Future`, `async`, `await` e `Future.delayed`.

## Estrutura do projeto

- `bin/clara_financas.dart`: ponto de entrada, menu interativo, leitura das opções e interação com o usuário.
- `lib/clara_financas.dart`: modelo de movimentação, regras de negócio, cálculos, filtros e resumo financeiro.
- `test/verificacao.dart`: verificações automatizadas das principais regras.
- `pubspec.yaml`: identificação e configuração do pacote Dart.

## Como executar

É necessário ter o [Dart SDK 3](https://dart.dev/get-dart) instalado.

Abra o terminal na pasta raiz do projeto e execute:

```sh
dart pub get
dart run
```

Para executar as verificações automatizadas:

```sh
dart analyze
dart run test/verificacao.dart
```

## Exemplo de uso

Considere os seguintes dados fictícios:

| Tipo | Descrição | Categoria | Valor |
|---|---|---|---:|
| Receita | Salário fictício | Trabalho | R$ 1.500,00 |
| Despesa | Mercado | Alimentação | R$ 250,50 |
| Despesa | Lanche | Alimentação | R$ 49,50 |

O resumo esperado é: receitas de R$ 1.500,00, despesas de R$ 300,00 e saldo de R$ 1.200,00. Se a despesa de mercado for removida, o saldo passa a R$ 1.450,50.

## Uso de inteligência artificial

O ChatGPT foi utilizado como ferramenta de apoio durante o desenvolvimento, especialmente para discutir a organização do projeto, esclarecer conceitos de Dart, auxiliar na elaboração e revisão de trechos de código e sugerir cenários de teste e documentação.

A participante realizou a preparação do ambiente com o Dart SDK, executou a instalação das dependências, a análise estática e o arquivo de verificações automatizadas. Também executou o programa no terminal e conferiu manualmente cadastros, consultas, filtros, resumo financeiro e remoção de movimentações. Os dados utilizados nas demonstrações são fictícios.

A ferramenta de IA foi utilizada como apoio; a execução dos comandos e a conferência prática dos resultados foram realizadas no ambiente local da participante.

## Observação

Este é um projeto acadêmico e demonstrativo. Não se destina ao registro de movimentações financeiras reais.

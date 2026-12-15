import 'dart:convert';
import 'dart:io';
import 'package:clara_financas/clara_financas.dart';

String entrada(String mensagem) {
  stdout.write(mensagem);
  final linha = stdin.readLineSync(encoding: utf8);
  if (linha == null) exit(0);
  return linha.trim();
}
void listar(List<Movimentacao> itens) {
  if (itens.isEmpty) { print('Nenhuma movimentação encontrada.'); return; }
  for (final m in itens) {
    print('#${m.id} | ${m.tipo.name} | ${m.descricao} | ${m.categoria} | ${reais(m.centavos)}');
  }
}
Future<void> main() async {
  // Padroniza a entrada e a saída do terminal em UTF-8, inclusive no Windows.
  stdout.encoding = utf8;
  final g = Gerenciador();
  print('CLARA FINANÇAS — Organize. Planeje. Realize.');
  print('Dados fictícios, armazenados em memória.');
  while (true) {
    print('\n========================================');
    print('1. Cadastrar receita\n2. Cadastrar despesa\n3. Consultar movimentações\n4. Filtrar movimentações\n5. Remover movimentação\n6. Resumo financeiro\n0. Sair');
    try {
      final opcao = entrada('Escolha: ');
      switch (opcao) {
        case '1':
        case '2':
          final descricao = entrada('Descrição: ');
          final valor = lerValor(entrada('Valor em reais: '));
          final categoria = entrada('Categoria: ');
          final m = g.cadastrar(descricao, valor, opcao == '1' ? Tipo.receita : Tipo.despesa, categoria);
          print('Movimentação cadastrada: #${m.id}');
          break;
        case '3':
          listar(g.itens);
          break;
        case '4':
          final filtro = entrada('1. Receita | 2. Despesa | 3. Categoria: ');
          if (filtro == '1') {
            listar(g.filtrar(tipo: Tipo.receita));
          } else if (filtro == '2') {
            listar(g.filtrar(tipo: Tipo.despesa));
          } else if (filtro == '3') {
            final categoriaFiltro = entrada('Categoria: ');
            if (categoriaFiltro.isEmpty) throw FormatException('Categoria vazia.');
            listar(g.filtrar(categoria: categoriaFiltro));
          } else { print('Opção inválida.'); }
          break;
        case '5':
          final id = int.tryParse(entrada('Identificador: '));
          print(id != null && g.remover(id) ? 'Movimentação removida.' : 'Identificador inexistente ou inválido.');
          break;
        case '6':
          print('Carregando resumo financeiro...');
          await g.carregarResumo();
          print('Receitas: ${reais(g.total(Tipo.receita))}');
          print('Despesas: ${reais(g.total(Tipo.despesa))}');
          print('Saldo: ${reais(g.saldo)}');
          print('Gastos por categoria:');
          final gastos = g.gastosPorCategoria();
          if (gastos.isEmpty) print('Nenhuma despesa.');
          gastos.forEach((categoria, valor) => print('  $categoria: ${reais(valor)}'));
          break;
        case '0':
          print('Até logo! Os dados desta sessão serão descartados.');
          return;
        default:
          print('Opção inválida.');
      }
    } catch (e) { print('Erro: $e'); }
  }
}

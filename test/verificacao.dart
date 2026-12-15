import 'package:clara_financas/clara_financas.dart';
void verificar(bool condicao) { if (!condicao) throw StateError('Teste falhou'); }
Future<void> main() async {
  final g = Gerenciador();
  g.cadastrar('Salário fictício', lerValor('1500'), Tipo.receita, 'Trabalho');
  final a = g.cadastrar('Mercado', lerValor('250,50'), Tipo.despesa, 'Alimentação');
  g.cadastrar('Lanche', lerValor('49,50'), Tipo.despesa, 'alimentação');
  verificar(g.itens.length == 3 && g.saldo == 120000);
  verificar(g.filtrar(tipo: Tipo.despesa).length == 2);
  verificar(g.filtrar(categoria: 'ALIMENTAÇÃO').length == 2);
  verificar(g.gastosPorCategoria()['alimentação'] == 30000);
  verificar(g.remover(a.id) && !g.remover(a.id) && g.saldo == 145050);
  for (final v in ['', '-1', '0', 'NaN', 'Infinity', 'abc', '1.234']) {
    var rejeitado = false;
    try { lerValor(v); } on FormatException { rejeitado = true; }
    verificar(rejeitado);
  }
  await g.carregarResumo();
  print('Testes concluídos com sucesso.');
}

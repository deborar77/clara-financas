enum Tipo { receita, despesa }

class Movimentacao {
  final int id, centavos;
  final String descricao, categoria;
  final Tipo tipo;
  Movimentacao(this.id, this.descricao, this.centavos, this.tipo, this.categoria);
}

String reais(int valor) {
  final a = valor.abs();
  return '${valor < 0 ? "-" : ""}R\$ ${a ~/ 100},${(a % 100).toString().padLeft(2, "0")}';
}

int lerValor(String texto) {
  final normal = texto.trim().replaceAll(',', '.');
  if (!RegExp(r'^\d+(\.\d{1,2})?$').hasMatch(normal)) {
    throw FormatException('Informe valor positivo com até duas casas decimais.');
  }
  final partes = normal.split('.');
  final inteiro = int.tryParse(partes[0]);
  if (inteiro == null || inteiro > 1000000000) throw FormatException('Valor muito alto.');
  final valor = inteiro * 100 + (partes.length == 2 ? int.parse(partes[1].padRight(2, '0')) : 0);
  if (valor <= 0) throw FormatException('Valor deve ser positivo.');
  return valor;
}

class Gerenciador {
  final List<Movimentacao> _itens = [];
  int _proximoId = 1;
  List<Movimentacao> get itens => List.unmodifiable(_itens);
  Movimentacao cadastrar(String descricao, int centavos, Tipo tipo, String categoria) {
    if (descricao.trim().isEmpty || categoria.trim().isEmpty || centavos <= 0) {
      throw FormatException('Descrição, categoria e valor positivo são obrigatórios.');
    }
    final item = Movimentacao(_proximoId++, descricao.trim(), centavos, tipo, categoria.trim());
    _itens.add(item);
    return item;
  }
  List<Movimentacao> filtrar({Tipo? tipo, String? categoria}) => _itens.where((m) =>
    (tipo == null || m.tipo == tipo) &&
    (categoria == null || m.categoria.toLowerCase() == categoria.trim().toLowerCase())).toList();
  bool remover(int id) {
    final antes = _itens.length;
    _itens.removeWhere((m) => m.id == id);
    return antes != _itens.length;
  }
  int total(Tipo tipo) => filtrar(tipo: tipo).fold(0, (soma, m) => soma + m.centavos);
  int get saldo => total(Tipo.receita) - total(Tipo.despesa);
  Map<String, int> gastosPorCategoria() {
    final gastos = <String, int>{};
    for (final m in filtrar(tipo: Tipo.despesa)) {
      gastos.update(m.categoria.toLowerCase(), (v) => v + m.centavos, ifAbsent: () => m.centavos);
    }
    return gastos;
  }
  Future<void> carregarResumo() async {
    await Future.delayed(const Duration(milliseconds: 700));
  }
}

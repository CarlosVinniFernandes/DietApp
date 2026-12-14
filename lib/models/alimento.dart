class Alimento {
  final String id;
  final String nome;
  final String descricao;
  final String categoria;
  final String porcao;
  final int calorias;
  final double proteina;
  final double carboidratos;

  const Alimento({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.categoria,
    required this.porcao,
    required this.calorias,
    required this.proteina,
    required this.carboidratos,
  });
}

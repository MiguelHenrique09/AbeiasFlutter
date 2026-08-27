class ItensCarrinho {
  final String nome;
  final String descricao;
  final double preco;
  int quantidade;

  ItensCarrinho({
    required this.nome,
    required this.descricao,
    required this.preco,
    required this.quantidade,
  });

  Map<String, dynamic> toJson() => {
    'nome': nome,
    'descricao': descricao,
    'preco': preco,
    'quantidade': quantidade,
  };

  factory ItensCarrinho.fromJson(Map<String, dynamic> json) => ItensCarrinho(
    nome: json['nome'],
    descricao: json['descricao'],
    preco: (json['preco'] as num).toDouble(),
    quantidade: json['quantidade'],
  );
}

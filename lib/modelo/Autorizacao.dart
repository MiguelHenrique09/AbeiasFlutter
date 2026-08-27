class Autorizacao {
  final String usuario;
  final String senha;
  final String tokenAutorizacao;

  Autorizacao({
    required this.usuario,
    required this.senha,
    required this.tokenAutorizacao,
  });

  Map<String, dynamic> toMap() => {
    'usuario': usuario,
    'senha': senha,
    'tokenAutorizacao': tokenAutorizacao,
  };

  factory Autorizacao.fromMap(Map<String, dynamic> map) => Autorizacao(
    usuario: map['usuario'] ?? '',
    senha: map['senha'] ?? '',
    tokenAutorizacao: map['tokenAutorizacao'] ?? '',
  );
}

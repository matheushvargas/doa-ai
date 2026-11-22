enum StatusDoacao {
  disponivel('Disponível'),
  reservada('Reservada'),
  concluida('Concluída');

  final String label;
  const StatusDoacao(this.label);

  static StatusDoacao fromString(String value) {
    return StatusDoacao.values.firstWhere(
      (e) => e.name == value || e.label.toLowerCase() == value.toLowerCase(),
      orElse: () => StatusDoacao.disponivel,
    );
  }
}

class Doacao {
  final String id;
  final String titulo;
  final String descricao;
  final String categoria;
  final String regiao;
  final String nomeDoador;
  final String contatoDoador;
  final DateTime dataCriacao;
  final StatusDoacao status;
  final String? imagemUrl;

  const Doacao({
    required this.id,
    required this.titulo,
    required this.descricao,
    required this.categoria,
    required this.regiao,
    required this.nomeDoador,
    required this.contatoDoador,
    required this.dataCriacao,
    this.status = StatusDoacao.disponivel,
    this.imagemUrl,
  });

  // Valida se os campos obrigatorios foram preenchidos
  bool get isValida =>
      titulo.trim().isNotEmpty &&
      descricao.trim().isNotEmpty &&
      categoria.trim().isNotEmpty &&
      regiao.trim().isNotEmpty &&
      nomeDoador.trim().isNotEmpty &&
      contatoDoador.trim().isNotEmpty;

  Doacao copyWith({
    String? id,
    String? titulo,
    String? descricao,
    String? categoria,
    String? regiao,
    String? nomeDoador,
    String? contatoDoador,
    DateTime? dataCriacao,
    StatusDoacao? status,
    String? imagemUrl,
  }) {
    return Doacao(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      descricao: descricao ?? this.descricao,
      categoria: categoria ?? this.categoria,
      regiao: regiao ?? this.regiao,
      nomeDoador: nomeDoador ?? this.nomeDoador,
      contatoDoador: contatoDoador ?? this.contatoDoador,
      dataCriacao: dataCriacao ?? this.dataCriacao,
      status: status ?? this.status,
      imagemUrl: imagemUrl ?? this.imagemUrl,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'descricao': descricao,
      'categoria': categoria,
      'regiao': regiao,
      'nomeDoador': nomeDoador,
      'contatoDoador': contatoDoador,
      'dataCriacao': dataCriacao.toIso8601String(),
      'status': status.name,
      'imagemUrl': imagemUrl,
    };
  }

  factory Doacao.fromMap(Map<String, dynamic> map) {
    return Doacao(
      id: map['id'] as String,
      titulo: map['titulo'] as String,
      descricao: map['descricao'] as String,
      categoria: map['categoria'] as String,
      regiao: map['regiao'] as String,
      nomeDoador: map['nomeDoador'] as String,
      contatoDoador: map['contatoDoador'] as String,
      dataCriacao: DateTime.parse(map['dataCriacao'] as String),
      status: StatusDoacao.fromString(map['status'] as String? ?? 'disponivel'),
      imagemUrl: map['imagemUrl'] as String?,
    );
  }
}

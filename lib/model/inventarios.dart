class Inventario {
  final String? id;
  String database;
  String nome;
  String classeProdutos;
  bool ind_finalizado;
  int saida;
  int entrada;

  Inventario({
    this.id,
    required this.database,
    required this.nome,
    required this.classeProdutos,
    required this.ind_finalizado,
    required this.saida,
    required this.entrada,
  });

  factory Inventario.fromJson(Map<String, dynamic> json) {
    return Inventario(
      id: json['id']?.toString(),
      database: json['database'] ?? '',
      nome: json['nome'] ?? '',
      classeProdutos: json['classeProdutos'] ?? '',
      ind_finalizado: json['ind_finalizado'] ?? false,
      saida: json['saida'] is int
          ? json['saida']
          : int.tryParse(json['saida']?.toString() ?? '0') ?? 0,
      entrada: json['entrada'] is int
          ? json['entrada']
          : int.tryParse(json['entrada']?.toString() ?? '0') ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'database': database,
      'nome': nome,
      'classeProdutos': classeProdutos,
      'ind_finalizado': ind_finalizado,
      'saida': saida,
      'entrada': entrada,
    };
  }

  Inventario copyWith({
    String? id,
    String? database,
    String? nome,
    String? classeProdutos,
    bool? ind_finalizado,
    int? saida,
    int? entrada,
  }) {
    return Inventario(
      id: id ?? this.id,
      database: database ?? this.database,
      nome: nome ?? this.nome,
      classeProdutos: classeProdutos ?? this.classeProdutos,
      ind_finalizado: ind_finalizado ?? this.ind_finalizado,
      saida: saida ?? this.saida,
      entrada: entrada ?? this.entrada,
    );
  }
}


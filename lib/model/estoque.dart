class Estoque {
    final String? id;
    String createdAt;
    String descricao; 
    String codigo;
    String classe;
    int qtd_estoque; 
    String ultima_alt; 
    String ultimo_inv; 
    String motivo_alt; 
    String user_alt; 


Estoque({
  this.id,
  required this.createdAt,
  required this.descricao,
  required this.codigo,
  required this.classe,
  required this.qtd_estoque,
  required this.ultima_alt,
  required this.ultimo_inv,
  required this.motivo_alt,
  required this.user_alt,  
});

factory Estoque.fromJson(Map<String, dynamic> json) {
  return Estoque(
    id: json['id']?.toString(),
    descricao: json['descricao'] ?? '',
    codigo: json['codigo'] ?? '',
    createdAt: json['createdAt'] ?? '',
    classe: json['classe'] ?? '',
    ultimo_inv: json['ultimo_inv'] ?? '',
    motivo_alt: json['motivo_alt'] ?? '',
    qtd_estoque: json['qtd_estoque'] ?? '',
    ultima_alt: json['ultima_alt'] ?? '',
    user_alt: json['user_alt'] ?? '',
  );
}

Map<String, dynamic> toJson() {
  return {
    'id': id,
    'descricao': descricao,
    'createdAt': createdAt,
    'codigo': codigo,
    'classe': classe,
    'qtd_estoque': qtd_estoque,
    'ultima_alt': ultima_alt,
    'ultimo_inv': ultimo_inv,
    'motivo_alt': motivo_alt,
    'user_alt': user_alt,
  };
}
  Estoque copyWitch({
    String? id,
    String? createdAt,
    String? descricao, 
    String? codigo,
    String? classe,
    int? qtd_estoque, 
    String? ultima_alt, 
    String? ultimo_inv, 
    String? motivo_alt, 
    String? user_alt,
  }) {
    return Estoque(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      descricao: descricao ?? this.descricao,
      codigo: codigo ?? this.codigo,
      classe: classe ?? this.classe,
      qtd_estoque: qtd_estoque ?? this.qtd_estoque,
      ultima_alt: ultima_alt ?? this.ultima_alt,
      ultimo_inv: ultimo_inv ?? this.ultimo_inv,
      motivo_alt: motivo_alt ?? this.motivo_alt,
      user_alt: user_alt ?? this.user_alt,
    );
  }

}

     
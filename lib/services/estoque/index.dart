import 'dart:convert';

import 'package:flutter_application_1/model/estoque.dart';
import 'package:http/http.dart' as http;

class EstoqueService {
  static const baseUrl = 'https://68ab9cb87a0bbe92cbb7e4cc.mockapi.io/api/v1';
  EstoqueService();

  Uri _uri(String path, [Map<String, dynamic>? query]) => Uri.parse(
    '$baseUrl$path',
  ).replace(queryParameters: query?.map((k, v) => MapEntry(k, v?.toString())));

  Future<List<Estoque>> getEstoque() async {
    final response = await http.get(_uri('/estoque'));

    if (response.statusCode == 200) {
      final body = json.decode(response.body) as List;
      return body
          .map((e) => Estoque.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    return [];
  }

  Future<bool> alterarEstoque({
    required String id,
    required String codigo,
    required int operacao,
    required int qtd,
  }) async {
    final estoqueAtual = await http.get(_uri('/estoque/$id'));
    print(json.decode(estoqueAtual.body)['qtd_estoque']);
    try {
      if (operacao == 0) {
        if (qtd == 0) {
          await http.put(
            _uri('/estoque/$id'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({'qtd_estoque': qtd}),
          );
        } else {
          await http.put(
            _uri('/estoque/$id'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({
              'qtd_estoque':
                  json.decode(estoqueAtual.body)['qtd_estoque'] - qtd,
            }),
          );
        }
      }
      if (operacao == 1) {
        await http.put(
          _uri('/estoque/$id'),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            'qtd_estoque': json.decode(estoqueAtual.body)['qtd_estoque'] + qtd,
          }),
        );
      }
      return true;
    } catch (e) {
      print("ERRO ao alterar:'$e");
      return false;
    }
  }

  Future<bool> insereProduto(Estoque produto) async {
    try {
      await http.post(
        _uri('/estoque'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(produto.toJson()),
      );
      return true;
    } catch (e) {
      print("ERRO ao inserir:'$e");
      return false;
    }
  }

  Future<bool> excluiProduto(String id) async {
    try {
      await http.delete(_uri('/estoque/$id'));
      return true;
    } catch (e) {
      print("ERRO ao deletar:'$e");
      return false;
    }
  }

  Future<Estoque?> getEstoqueFiltrado(String codigo) async {
    final response = await http.get(_uri('/estoque'));
    print(codigo);
    print("CODIGO CIMA CCHEGOU AQUI");
    if (response.statusCode == 200) {
      final body = json.decode(response.body) as List;
      final list = body
          .map((e) => Estoque.fromJson(e as Map<String, dynamic>))
          .toList();
      print(list);
      print("LISTA CIMA CCHEGOU AQUI");
      final teste = list.where((element) => element.codigo == codigo);
      print("TESTE $teste");

      print('lista carregada: $list');

      final estoque = list.firstWhere(
        (element) => element.codigo == codigo,
        orElse: () => Estoque(
          id: '',
          codigo: '',
          descricao: '',
          qtd_estoque: 0,
          createdAt: '',
          classe: '',
          ultima_alt: '',
          ultimo_inv: '',
          motivo_alt: '',
          user_alt: '',
        ),
      );

      print('estoque encontrado: ${estoque.codigo} - ${estoque.descricao}');
      return estoque;
    }
    return null;
  }

  Future<bool> mudaEstoqueQtd({required String id, required int qtd}) async {
    final estoqueAtual = await http.get(_uri('/estoque/$id'));
    print(json.decode(estoqueAtual.body)['qtd_estoque']);
    try {
      await http.put(
        _uri('/estoque/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'qtd_estoque': qtd}),
      );
      return true;
    } catch (e) {
      print("ERRO ao alterar:'$e");
      return false;
    }
  }
}

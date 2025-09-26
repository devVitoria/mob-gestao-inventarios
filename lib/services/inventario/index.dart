import 'dart:convert';
import 'package:flutter_application_1/model/inventarios.dart';
import 'package:http/http.dart' as http;

class InventarioService {
  static const baseUrl = 'https://68d35a2a214be68f8c65899f.mockapi.io';
  InventarioService();

  Uri _uri(String path, [Map<String, dynamic>? query]) => Uri.parse(
    '$baseUrl$path',
  ).replace(queryParameters: query?.map((k, v) => MapEntry(k, v?.toString())));

Future<List<Inventario>> getInventarios() async {
  final response = await http.get(_uri('/inventarios'));

  if (response.statusCode == 200) {
    final body = json.decode(response.body) as List;
    return body
        .map((e) => Inventario.fromJson(e as Map<String, dynamic>))
        .where((inv) => inv.ind_finalizado == false) 
        .toList();
  }

  return [];
}

  Future<bool> incluiSaidaEntrada(String id, int qtd, int dif ) async {
     final atualCount = await http.get(_uri('/inventarios/$id'));
    try {
      if (dif == 0){
 await http.put(
        _uri('/inventarios/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
              'saida':
                  json.decode(atualCount.body)['saida'] + qtd,
            }),
      );
      }
      else{
      await http.put(
        _uri('/inventarios/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
              'entrada':
                  json.decode(atualCount.body)['entrada'] + qtd,
            }),
      );
      }
      return true;
    } catch (e) {
      print("ERRO ao alterar:'$e");
      return false;
    }
  }

  Future<bool> insereInventario(Inventario produto) async {
    try {
      await http.post(
        _uri('/inventarios'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(produto.toJson()),
      );
      return true;
    } catch (e) {
      print("ERRO ao inserir:'$e");
      return false;
    }
  }

  Future<bool> excluiInventario(String id) async {
    try {
      await http.delete(_uri('/inventarios/$id'));
      return true;
    } catch (e) {
      print("ERRO ao deletar:'$e");
      return false;
    }
  }

  Future<bool> atualizaInventario(Inventario produto) async {
    try {
      await http.put(
        _uri('/inventarios/${produto.id}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(produto.toJson()),
      );
      return true;
    } catch (e) {
      print("ERRO ao atualizar:'$e");
      return false;
    }
  }

  Future<Inventario?> getInventarioById(String id) async {
    try {
      final response = await http.get(_uri('/inventarios/$id'));

      if (response.statusCode == 200) {
        final body = json.decode(response.body) as Map<String, dynamic>;
        return Inventario.fromJson(body);
      }
      return null;
    } catch (e) {
      print("ERRO ao buscar por ID:'$e");
      return null;
    }
  }

Future<void> finalizaInventario(String id) async {
  final response = await http.put(
    _uri('/inventarios/$id'),
    headers: {'Content-Type': 'application/json'},
    body: json.encode({'ind_finalizado': true}),
  );

  if (response.statusCode != 200) {
    throw Exception('Erro ao finalizar inventário: ${response.statusCode}');
  }
}

Future<Inventario> retornaFinalizado(String id) async {
  final response = await http.get(_uri('/inventarios/$id'));

  if (response.statusCode == 200) {
    final data = json.decode(response.body) as Map<String, dynamic>;
    return Inventario.fromJson(data);
  } else {
    throw Exception('Erro ao buscar inventário: ${response.statusCode}');
  }
}


}

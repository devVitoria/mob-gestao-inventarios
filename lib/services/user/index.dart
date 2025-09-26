import 'package:flutter_application_1/model/user.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class UserService {
  static const String baseUrl = 'https://68ab9cb87a0bbe92cbb7e4cc.mockapi.io/api/v1';
  UserService();

  Uri _uri(String path, [Map<String, dynamic>? query]) => Uri.parse(
    '$baseUrl$path',
  ).replace(queryParameters: query?.map((k, v) => MapEntry(k, v?.toString())));

  Future<User> register(User user) async {
    final response = await http.post(
      _uri('/user'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(user.toJson()),
    );
      return User.fromJson(json.decode(response.body));
  }

  Future<String> getUserByName(String name) async {
    print("NOMEE $name");

    final response = await http.get(
      _uri('/user', {'name': name}),
      headers: {'Content-Type': 'application/json'},
    );
   final result = jsonDecode(response.body);
  print(result); 
  return result; 
  }

  Future<User> login(User user) async {
    final response = await http.get(
      _uri('/user', {'name': user.name, 'password': user.password}),
      headers: {'Content-Type': 'application/json'},
    );
    
 
  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    if (data is List && data.isNotEmpty) {
      return User.fromJson(data.first);
    } else {
      throw Exception('Usuário não encontrado');
    }
  } else {
    throw Exception('Erro na requisição: ${response.statusCode}');
  }
}}
import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/estoque.dart';
import 'package:flutter_application_1/model/inventarios.dart';
import 'package:flutter_application_1/services/estoque/index.dart';
import 'package:flutter_application_1/services/inventario/index.dart';
import 'package:intl/intl.dart';


class CreateProdutoPage extends StatefulWidget {
  const CreateProdutoPage({super.key});

  @override
  State<CreateProdutoPage> createState() => _CreateProdutoPageState();
}

class _CreateProdutoPageState extends State<CreateProdutoPage> {
  final TextEditingController _descricao = TextEditingController();
  final TextEditingController _codigo =
      TextEditingController();
    final TextEditingController _classe =
      TextEditingController();
  final estoqueService = EstoqueService();

 
  void _limparCampos() {
    _descricao.clear();
    _codigo.clear();
     _classe.clear();
 
  }
late String userName;

  @override
void didChangeDependencies() {
  super.didChangeDependencies();

  final args =
      ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

  userName = args['userName'] as String;
}

  void _enviarProd() async {
    try {
    final produto = Estoque(
     classe: _classe.text.trim(),
     codigo: _codigo.text.trim(),
     descricao: _descricao.text.trim(),
     qtd_estoque: 0,
     createdAt: DateFormat('dd/MM/yyyy').format(DateTime.now()),
     motivo_alt: 'criação',
     ultima_alt: DateFormat('dd/MM/yyyy').format(DateTime.now()),
     ultimo_inv: userName,
     user_alt: 'Nome por arg',
    
    );
    final create = await estoqueService.insereProduto(produto);
    print('Inventário criado: $produto');
    _limparCampos();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('produto cadastrado com sucesso!')),
    );

    } catch (e) {
      print('Erro ao criar produto: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erro ao cadastrar produto.')),
      );
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 227, 229, 231),
      appBar: AppBar(
        title: const Text(
          "VDS",
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255),
          ),
        ),
         backgroundColor: Theme.of(context).colorScheme.primary,
        centerTitle: true,
        bottom: const PreferredSize(
          preferredSize: Size.zero,
          child: Text(
            "Gestão de Inventários - Novo",
            style: TextStyle(
              color: Color.fromARGB(255, 255, 255, 255),
            ),
          ),
        ),
        actions: const [
          Padding(padding: EdgeInsets.only(right: 12)),
          Row(
            children: [
              Icon(Icons.notifications,
                  color: Color.fromARGB(255, 255, 255, 255)),
              SizedBox(width: 12),
              Icon(Icons.account_circle_sharp,
                  color: Color.fromARGB(255, 255, 255, 255)),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Cadastrar um produto',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _descricao,
                decoration: const InputDecoration(
                  labelText: 'Descrição',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _codigo,
                decoration: const InputDecoration(
                  labelText: 'Código',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _classe,
                decoration: const InputDecoration(
                  labelText: 'Classe do produto',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
        
              const SizedBox(height: 16),

      
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: _limparCampos,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 47, 32, 59)),
                    child: const Text('Limpar'),
                  ),
                  ElevatedButton(
                    onPressed: _enviarProd,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 188, 188, 202)),
                    child: const Text('Enviar'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

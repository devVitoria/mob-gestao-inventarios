import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/inventarios.dart';
import 'package:flutter_application_1/services/inventario/index.dart';
import 'package:intl/intl.dart';


class InventoryCreatePage extends StatefulWidget {
  const InventoryCreatePage({super.key});

  @override
  State<InventoryCreatePage> createState() => _InventoryCreatePageState();
}

class _InventoryCreatePageState extends State<InventoryCreatePage> {
  final TextEditingController _databaseController = TextEditingController();
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _classeProdutosController =
      TextEditingController();
  final inventoryService = InventarioService();


  void _limparCampos() {
    _databaseController.clear();
    _nomeController.clear();
    _classeProdutosController.clear();
 
  }

  void _enviarInventario() async {
    try {
    final inventario = Inventario(
      database: _databaseController.text.trim(),
      nome: _nomeController.text.trim(),
      classeProdutos: _classeProdutosController.text.trim(),
     ind_finalizado: false,
      saida: 0,
      entrada: 0,
    );
    final create = await inventoryService.insereInventario(inventario);
    print('Inventário criado: $inventario');
    _limparCampos();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Inventário cadastrado com sucesso!')),
    );

    } catch (e) {
      print('Erro ao criar inventário: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erro ao cadastrar inventário.')),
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
                'Cadastrar Inventário',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _databaseController,
                decoration: const InputDecoration(
                  labelText: 'Database',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _nomeController,
                decoration: const InputDecoration(
                  labelText: 'Nome',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _classeProdutosController,
                decoration: const InputDecoration(
                  labelText: 'Classe de Produtos',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

            
              const SizedBox(height: 12),

        
              const SizedBox(height: 16),

      
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: _limparCampos,
                    style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).colorScheme.primary),
                    child: const Text('Limpar'),
                  ),
                  ElevatedButton(
                    onPressed: _enviarInventario,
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

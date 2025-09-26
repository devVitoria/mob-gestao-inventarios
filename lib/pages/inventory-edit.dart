import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/inventarios.dart';
import 'package:flutter_application_1/services/inventario/index.dart';

class InventoryEditPage extends StatefulWidget {
  const InventoryEditPage({super.key});

  @override
  State<InventoryEditPage> createState() => _InventoryEditPageState();
}

class _InventoryEditPageState extends State<InventoryEditPage> {
  final TextEditingController _databaseController = TextEditingController();
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _classeProdutosController =
      TextEditingController();
  final inventoryService = InventarioService();

  Inventario? inventario;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Inventario) {
      inventario = args;

      _databaseController.text = inventario?.database ?? '';
      _nomeController.text = inventario?.nome ?? '';
      _classeProdutosController.text = inventario?.classeProdutos ?? '';
    }

  }

  void _limparCampos() {
    _databaseController.clear();
    _nomeController.clear();
    _classeProdutosController.clear();
  }

  void _excluirInv() async {
       if (inventario == null) return;
       try {

        await inventoryService.excluiInventario(inventario?.id ?? '');
         ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Inventário excluido com sucesso!.')),
      );
        Navigator.pop(context);

       } catch (e) {
      print('Erro ao excluit inventário: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erro ao excluir inventário.')),
      );
      Navigator.pop(context);

    }
  }

  void _atualizarInventario() async {
    if (inventario == null) return;

    try {
      final atualizado = Inventario(
        id: inventario!.id,
        database: _databaseController.text.trim(),
        nome: _nomeController.text.trim(),
        classeProdutos: _classeProdutosController.text.trim(),
        ind_finalizado: false,
        saida: 0,
        entrada: 0,
      );

      await inventoryService.atualizaInventario(atualizado);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Inventário atualizado com sucesso!')),
      );

      Navigator.pop(context, true); 
    } catch (e) {
      print('Erro ao atualizar inventário: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erro ao atualizar inventário.')),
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
          style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        centerTitle: true,
        bottom: const PreferredSize(
          preferredSize: Size.zero,
          child: Text(
            "Editar Inventário",
            style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
          ),
        ),
        actions: const [
          Padding(padding: EdgeInsets.only(right: 12)),
          Row(
            children: [
              Icon(Icons.notifications, color: Color.fromARGB(255, 255, 255, 255)),
              SizedBox(width: 12),
              Icon(Icons.account_circle_sharp, color: Color.fromARGB(255, 255, 255, 255)),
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
                'Editar Inventário',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _databaseController,
                decoration: const InputDecoration(
                  labelText: 'Database (dd/MM/yyyy)',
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
              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: _limparCampos,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 47, 32, 59),
                    ),
                    child: const Text('Limpar'),
                  ),
                  ElevatedButton(
                    onPressed: _atualizarInventario,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 188, 188, 202),
                    ),
                    child: const Text('Salvar'),
                  ),
                ],
              ),
                 const SizedBox(height: 16),
                ElevatedButton(
                    onPressed: _excluirInv,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 188, 188, 202),
                    ),
                    child: const Text('Excluir inventário'),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/inventarios.dart';
import 'package:flutter_application_1/routes.dart';
import 'package:flutter_application_1/services/estoque/index.dart';
import 'package:flutter_application_1/services/inventario/index.dart';
import 'package:intl/intl.dart';

class CountPage extends StatefulWidget {
  const CountPage({super.key});

  @override
  State<CountPage> createState() => _CountPageState();
}

class _CountPageState extends State<CountPage> {
  final TextEditingController _produto = TextEditingController();
  final TextEditingController _quantide = TextEditingController();
  final inventoryService = InventarioService();
  final estoqueService = EstoqueService();

  void _limparCampos() {
    _produto.clear();
    _quantide.clear();
  }

  late String inventarioId;
  late String classeInventario;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    inventarioId = args['inventarioId'] as String;
    classeInventario = args['classeInventario'] as String;
  }

  void _enviarInventario() async {
    try {
      final create = await estoqueService.getEstoqueFiltrado(
        _produto.text.trim(),
      );
      if (create?.classe != classeInventario) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Produto informado NÃO pertence a classe inventariada!',
            ),
          ),
        );
        return;
      }
      if (create?.codigo == _produto.text.trim()) {
        if ((create?.qtd_estoque ?? 0) > int.parse(_quantide.text)) {
          await estoqueService.mudaEstoqueQtd(
            id: create?.id ?? '',
            qtd: int.parse(_quantide.text.trim()),
          );
          await inventoryService.incluiSaidaEntrada(
            inventarioId,
            int.parse(_quantide.text),
            1,
          );
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Contagem adicionada!')));
          _limparCampos();
        } else {
          await inventoryService.incluiSaidaEntrada(
            inventarioId,
            int.parse(_quantide.text),
            0,
          );
          await estoqueService.mudaEstoqueQtd(
            id: create?.id ?? '',
            qtd: int.parse(_quantide.text.trim()),
          );
          _limparCampos();
        }
      }
      _limparCampos();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Inventário cadastrado com sucesso!')),
      );
    } catch (e) {
      print('Erro ao enviar a contagem: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erro ao enviar a contagem:')),
      );
    }
  }

  void _resumoFinal() async {
    await inventoryService.finalizaInventario(inventarioId);
    final dadosInvFi = await inventoryService.retornaFinalizado(inventarioId);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Inventário ${dadosInvFi.nome} finalizado!'),
          content: Column(
            children: [
              Text('Total de peças com entrada: ${dadosInvFi.saida}'),
              Text('Total de peças com saida: ${dadosInvFi.entrada}'),
              Text('Database: ${dadosInvFi.database}'),
              Text(
                "Finalização ${DateFormat('dd/MM/yyyy HH:mm').format(DateTime.now())}",
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fechar'),
            ),
          ],
        );
      },
    );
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
            "Gestão de Inventários - Novo",
            style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
          ),
        ),
        actions: const [
          Padding(padding: EdgeInsets.only(right: 12)),
          Row(
            children: [
              Icon(
                Icons.notifications,
                color: Color.fromARGB(255, 255, 255, 255),
              ),
              SizedBox(width: 12),
              Icon(
                Icons.account_circle_sharp,
                color: Color.fromARGB(255, 255, 255, 255),
              ),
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
                'Contagem de Inventário',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _produto,
                decoration: const InputDecoration(
                  labelText: 'Código do Produto',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _quantide,
                decoration: const InputDecoration(
                  labelText: 'Quantidade em estoque',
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
                      backgroundColor: const Color.fromARGB(255, 47, 122, 141),
                    ),
                    child: const Text('Limpar'),
                  ),
                  ElevatedButton(
                    onPressed: _enviarInventario,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 184, 227, 233),
                    ),
                    child: const Text('Enviar'),
                  ),
                ],
              ),
               const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _resumoFinal,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 188, 188, 202),
                ),
                child: const Text('Finalizar iventário'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

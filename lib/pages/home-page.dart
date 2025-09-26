import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/estoque.dart';
import 'package:flutter_application_1/model/inventarios.dart';
import 'package:flutter_application_1/model/user.dart';
import 'package:flutter_application_1/routes.dart';
import 'package:flutter_application_1/services/estoque/index.dart';
import 'package:flutter_application_1/services/inventario/index.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomePage extends StatefulWidget {
  final User user;
  const HomePage({super.key, required this.user});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _produtoController = TextEditingController();
  final _quantidadeAlteracao = TextEditingController();
  final _estoqueService = EstoqueService();
  final _inventoryService = InventarioService();
  List<Estoque> _lista = [];
  List<Inventario> _listaInv = [];
  Estoque? _listaFiltrada;

  @override
  void initState() {
    super.initState();
    _carregarEstoque();
    _carregarInventarios();
  }

  void _carregarEstoque() async {
    final dados = await _estoqueService.getEstoque();
    setState(() {
      _lista = dados;
    });
  }

  void _carregarInventarios() async {
    final dados = await _inventoryService.getInventarios();
    setState(() {
      _listaInv = dados;
    });
  }

  Future<bool> _alteraEstoque(String id, String codigo, int op, int qtd) async {
    try {
      final enviado = await _estoqueService.alterarEstoque(
        id: id,
        codigo: codigo,
        operacao: op,
        qtd: qtd,
      );
      return true;
    } catch (e) {
      print("ERRO ao enviar estoque: '$e");
      return false;
    }
  }

  void _deletaProduto(String id) async {
    try {
      final excluido = await _estoqueService.excluiProduto(id);
      print("Produto excluído com sucesso");
    } catch (e) {
      print("ERRO ao deletar produto: '$e");
    }
  }

  void _buscarProduto() async {
    try {
      final result = await _estoqueService.getEstoqueFiltrado(
        _produtoController.text.trim(),
      );
      setState(() {
        _listaFiltrada = result;
      });
      print(result);
    } catch (e) {
      print("ERRO ao buscar produto: '$e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 3,
      child: Scaffold(
        drawer: _AppDrawer(user: widget.user,  onReload: () {
    _carregarEstoque();
    _carregarInventarios();
  },),
        backgroundColor: const Color.fromARGB(255, 227, 229, 231),

        appBar: AppBar(
          iconTheme: IconThemeData(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          title: Text(
            "Gestão de Inventários",

            style: TextStyle(
              color: Color(const Color.fromARGB(255, 255, 255, 255).value),
            ),
          ),
          backgroundColor: Theme.of(context).colorScheme.primary,
          centerTitle: true,
          bottom: PreferredSize(
            child: Text(
              "Bem vindo, ${widget.user.name}",
              style: TextStyle(
                color: Color(const Color.fromARGB(255, 255, 255, 255).value),
              ),
            ),
            preferredSize: Size.zero,
          ),

          actions: [
            Padding(padding: EdgeInsets.only(right: 12)),
            Row(
              children: [
                Icon(
                  Icons.notifications,
                  color: Color(const Color.fromARGB(255, 255, 255, 255).value),
                ),
                SizedBox(width: 12),
                Icon(
                  Icons.account_circle_sharp,
                  color: Color(const Color.fromARGB(255, 255, 255, 255).value),
                ),
              ],
            ),
          ],
        ),
        body: TabBarView(
          children: [
            _firtTab(listaInventarios: _listaInv),

            _secondTab(
              lista: _lista,
              inputQtd: _quantidadeAlteracao,
              onAlterarEstoque: _alteraEstoque,
                onReload: () {
    _carregarEstoque();
    _carregarInventarios();
  },
            ),

            _thirthTab(
              produtoController: _produtoController,
              buscarProd: _buscarProduto,
              lista: _listaFiltrada,
              deletaProduto: _deletaProduto,
            ),
          ],
        ),
        bottomNavigationBar: TabBar(
          tabs: [
            Tab(
              icon: Icon(
                Icons.home,
                color: Color(const Color.fromARGB(255, 3, 3, 48).value),
              ),
              text: "Home",
            ),
            Tab(
              icon: Icon(
                Icons.calculate,
                color: Color(const Color.fromARGB(255, 3, 3, 48).value),
              ),
              text: "Alterar estoque",
            ),
            Tab(
              icon: Icon(
                Icons.search,
                color: Color(const Color.fromARGB(255, 3, 3, 48).value),
              ),
              text: "Pesquisa",
            ),
          ],

          labelColor: Color(const Color.fromARGB(255, 3, 3, 48).value),
          unselectedLabelColor: Colors.white,
        ),
      ),
    );
  }
}

class _AppDrawer extends StatelessWidget {
  final User user;
  final VoidCallback onReload; 

  const _AppDrawer({
    Key? key,
    required this.user,
    required this.onReload,   
  }) : super(key: key);

  String get _initials {
    final parts = user.name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return 'U';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts.first.characters.first + parts.last.characters.first)
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              margin: EdgeInsets.zero,
              arrowColor: Color(const Color.fromARGB(255, 3, 3, 48).value),
              accountName: Text('Ações para ${user.name}'),
              accountEmail: const Text('cargo: Colaborador'),
              currentAccountPicture: CircleAvatar(child: Text(_initials)),
            ),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: const Text('Início'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.add_chart_sharp),
              title: const Text('Cadastrar Inventário'),
              onTap: () {
                Navigator.pushNamed(context, Routes.invcreate).then((_) {
   onReload();
  });;
              },
            ),

            ListTile(
              leading: const Icon(Icons.add),
              title: const Text('Cadastrar um produto'),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  Routes.createprod,
                  arguments: {'userName': user.name},
                ).then((_) {
    onReload;
  });;;
              },
            ),
            ListTile(
              leading: const Icon(Icons.map),
              title: const Text('Mapa'),
              onTap: () {
                Navigator.pushNamed(context, Routes.map);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Configurações'),
              onTap: () {
                Navigator.pushNamed(context, Routes.settings);
              },
            ),
            const Spacer(),
            const Divider(height: 0),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Sobre'),
              onTap: () {
                Navigator.pushNamed(context, Routes.about);
                
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Sair'),
              onTap: () {
                Navigator.pushReplacementNamed(context, Routes.login);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _firtTab extends StatelessWidget {
  final List<Inventario> listaInventarios;

  const _firtTab({Key? key, required this.listaInventarios}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Text("Bem-vindo, ${context}"),
          const SizedBox(height: 6),
          Text(
            "Inventários",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          for (var p in listaInventarios)
            _cardInventory(
              id: p.id ?? '',
              nome: p.nome,
              database: p.database,
              classe: p.classeProdutos,
            ),
        ],
      ),
    );
  }
}

class _cardProduct extends StatelessWidget {
  final String id;
  final String cod;
  final String classe;
  final String desc;
  final int est;
  final String ultimo_inv;
  final String ultima_alt;
  final String motivo_alt;
  final String user_alt;
  final TextEditingController inputQtd;
  final VoidCallback onReload;
  final Future<bool> Function(String id, String codigo, int op, int qtd)
  onAlterarEstoque;

  const _cardProduct({
    Key? key,
    required this.id,
    required this.cod,
    required this.classe,
    required this.desc,
    required this.est,
    required this.ultimo_inv,
    required this.ultima_alt,
    required this.motivo_alt,
    required this.user_alt,
    required this.inputQtd,
    required this.onAlterarEstoque,
      required this.onReload,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Color(const Color.fromARGB(255, 186, 186, 190).value),
      child: ListTile(
        title: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text(cod), Text(classe)],
            ),
            Text("ESTOQUE: $est UNIDADES"),
          ],
        ),
        subtitle: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 6),
            Text(desc),
            SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                      builder: (context) => Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Alterar estoque do item $cod',
                              style: TextStyle(fontSize: 20),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'INSERIR ESTOQUE',
                              style: TextStyle(fontSize: 10),
                            ),
                            SizedBox(height: 10),
                            Form(
                              child: Column(
                                children: [
                                  TextFormField(
                                    controller: inputQtd,
                                    decoration: InputDecoration(
                                      labelText: 'Quantidade',
                                      border: OutlineInputBorder(),
                                    ),
                                    keyboardType: TextInputType.number,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text('Cancelar'),
                                ),

                                ElevatedButton(
                                  onPressed: () async {
                                    await onAlterarEstoque(
                                      id,
                                      cod,
                                      1,
                                      int.parse(inputQtd.text),
                                    );
                                    onReload();
                                    Navigator.pop(context);
                                  },
                                  child: Text('Enviar'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.add,
                    color: Color.fromARGB(255, 26, 109, 124),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                      builder: (context) => Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Alterar estoque do item $cod',
                              style: TextStyle(fontSize: 20),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'RETIRAR ESTOQUE',
                              style: TextStyle(fontSize: 10),
                            ),
                            SizedBox(height: 10),
                            Form(
                              child: Column(
                                children: [
                                  TextFormField(
                                    controller: inputQtd,
                                    decoration: InputDecoration(
                                      labelText: 'Quantidade',
                                      hintText:
                                          'Coloque 0 para zerar o estoque',
                                      border: OutlineInputBorder(),
                                    ),
                                    keyboardType: TextInputType.number,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text('Cancelar'),
                                ),

                                ElevatedButton(
                                  onPressed: () async => {
                                    await onAlterarEstoque(
                                      id,
                                      cod,
                                      0,
                                      int.parse(inputQtd.text),
                                    ),
                                        onReload(),
                                    Navigator.pop(context),
                                  },
                                  child: Text('Enviar'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.delete,
                    color: Color.fromARGB(255, 109, 12, 5),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                      builder: (context) => Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Histórico do item $cod',
                              style: TextStyle(fontSize: 20),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Últimos registros',
                              style: TextStyle(fontSize: 10),
                            ),
                            SizedBox(height: 10),
                            Center(
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("Último Inventário:"),
                                      Text(ultimo_inv),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("Última Alteração:"),
                                      Text(ultima_alt),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("Motivo  da Alteração:"),
                                      Text(motivo_alt),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("Usuário da Alteração:"),
                                      Text(user_alt),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text('Fechar'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.history,
                    color: Color.fromARGB(255, 10, 50, 83),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _cardInventory extends StatelessWidget {
  final String id;
  final String nome;
  final String database;
  final String classe;

  const _cardInventory({
    Key? key,
    required this.id,
    required this.nome,
    required this.database,
    required this.classe,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: const Color.fromARGB(255, 186, 186, 190),
      child: ListTile(
        onTap: () => {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            builder: (context) => Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Ações para este inventário',
                    style: TextStyle(fontSize: 20),
                  ),

                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton(
                        onPressed: () => Navigator.pushNamed(
                          context,
                          Routes.count,
                          arguments: {
                            'classeInventario': classe,
                            'inventarioId': id,
                          },
                        ),
                        child: Text('Contagem'),
                      ),

                      ElevatedButton(
                        onPressed: () => {
                          Navigator.pushNamed(
                            context,
                            Routes.invedit,
                            arguments: Inventario(
                              database: database,
                              nome: nome,
                              classeProdutos: classe,
                              saida: 0,
                              entrada: 0,
                              ind_finalizado: false,
                              id: id,
                            ),
                          ),
                        },
                        child: Text('Editar inventário'),
                      ),
                      ElevatedButton(
                        onPressed: () => {Navigator.pop(context)},
                        child: Text('Fechar'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        },
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              nome,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(classe, style: const TextStyle(color: Colors.black54)),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            "Data base: $database",
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ),
    );
  }
}

class _secondTab extends StatelessWidget {
  final List<Estoque> lista;
  final TextEditingController inputQtd;
   final VoidCallback onReload;
  final Future<bool> Function(String id, String codigo, int op, int qtd)
  onAlterarEstoque;

  const _secondTab({
    Key? key,
    required this.lista,
    required this.inputQtd,
    required this.onAlterarEstoque,
      required this.onReload,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(14),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            children: [
              const SizedBox(height: 6),
              Text(
                "Estoque por Item",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              for (var p in lista)
                _cardProduct(
                  id: p.id ?? '0',
                  onAlterarEstoque: onAlterarEstoque,
                  inputQtd: inputQtd,
                  cod: p.codigo,
                  classe: p.classe,
                  desc: p.descricao,
                  est: p.qtd_estoque,
                  key: Key(p.codigo),
                  motivo_alt: p.motivo_alt,
                  ultima_alt: p.ultima_alt,
                  ultimo_inv: p.ultimo_inv,
                  user_alt: p.user_alt,
                  onReload: onReload,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _thirthTab extends StatelessWidget {
  final TextEditingController produtoController;
  final void Function(String id) deletaProduto;
  final Estoque? lista;
  final void Function() buscarProd;
  const _thirthTab({
    Key? key,
    required this.produtoController,
    required this.buscarProd,
    required this.lista,
    required this.deletaProduto,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            children: [
              const SizedBox(height: 6),
              Text("Busca por Item", style: TextStyle(fontSize: 20)),
              const SizedBox(height: 12),
              TextFormField(
                controller: produtoController,
                decoration: InputDecoration(
                  labelText: "Produto",
                  hintText: 'Digite o código do item ou cole a descrição',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => {buscarProd()},
                  child: const Text('Pesquisar'),
                ),
              ),

              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(padding: EdgeInsets.only(left: 12)),
                  lista?.codigo == produtoController.text.trim()
                      ? Column(
                          children: [
                            Text(
                              "Informações encontradas para o item ${lista?.codigo}",
                              style: TextStyle(fontSize: 20),
                            ),
                            const SizedBox(height: 6),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(lista?.codigo ?? ''),
                                    Text(lista?.classe ?? ''),
                                  ],
                                ),
                                Text(
                                  "ESTOQUE: ${lista?.qtd_estoque ?? 0} UNIDADES",
                                ),
                              ],
                            ),
                            SizedBox(height: 6),
                            Text("Descrição: ${lista?.descricao}"),
                            Text("Último inventário: ${lista?.ultimo_inv}"),
                            Text("Última alteração: ${lista?.ultima_alt}"),
                            Text(
                              "Motivo da última alteração: ${lista?.motivo_alt}",
                            ),
                            Text(
                              "Usuário da última alteração: ${lista?.user_alt}",
                            ),
                            SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text("Excluir o cadastro desse produto:"),
                                IconButton(
                                  onPressed: () => {
                                    deletaProduto(lista?.id ?? ''),
                                  },
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Color.fromARGB(255, 109, 12, 5),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        )
                      : const SizedBox.shrink(),
                ],
              ),
              const SizedBox(height: 6),
            ],
          ),
        ),
      ),
    );
  }
}

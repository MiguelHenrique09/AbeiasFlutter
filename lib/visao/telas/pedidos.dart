import 'package:flutter/material.dart';
import 'package:trailer_dm/visao/util/layout.dart';
import 'package:trailer_dm/visao/telas/login.dart';
import 'package:trailer_dm/controle/LocalStorageService.dart';
import 'package:trailer_dm/controle/AutorizacaoController.dart';

class Pedidos extends StatefulWidget {
  const Pedidos({super.key});

  @override
  State<Pedidos> createState() => _PedidosState();
}

class _PedidosState extends State<Pedidos> {
  final LocalStorageService _storage = LocalStorageService();

  List<Map<String, dynamic>> _pedidosCliente = [];
  List<Map<String, dynamic>> _pedidosApi = [];

  bool _carregando = true;
  bool _naoLogado = false;

  @override
  void initState() {
    super.initState();
    _verificarLoginECarregar();
  }

  Future<void> _verificarLoginECarregar() async {
    final logado = await AutorizacaoController.verificaAutorizacaoOffline();

    if (!logado) {
      if (mounted) {
        setState(() {
          _naoLogado = true;
          _carregando = false;
        });
      }
      return;
    }

    await _carregarPedidos();
  }

  Future<void> _carregarPedidos() async {
    final pedidosCliente = await _storage.carregarPedidosCliente();
    final cache = await _storage.carregarPedidosCache();

    if (!mounted) return;

    setState(() {
      _pedidosCliente = pedidosCliente;
      _pedidosApi = cache;
      _carregando = false;
    });

    // Aqui você pode buscar os pedidos da API futuramente.
    //
    // try {
    //   final resultadoApi = await _buscarPedidosApi();
    //   await _storage.salvarPedidosCache(resultadoApi);
    //
    //   if (!mounted) return;
    //
    //   setState(() {
    //     _pedidosApi = resultadoApi;
    //   });
    // } catch (_) {
    //   // Sem internet: mantém o cache
    // }
  }

  // Future<List<Map<String, dynamic>>> _buscarPedidosApi() async {
  //   await Future.delayed(const Duration(seconds: 1));
  //   return pedidos;
  // }

  @override
  Widget build(BuildContext context) {
    return Layout(currentIndex: 2, body: _conteudo());
  }

  Widget _conteudo() {
    if (_naoLogado) {
      return Center(
        child: Container(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Faça login",
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                "Você precisa estar logado para visualizar seus pedidos.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.black54),
              ),
            ],
          ),
        ),
      );
    }

    final pedidosExibidos = [..._pedidosCliente, ..._pedidosApi];

    if (_carregando && pedidosExibidos.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          color: Colors.orange,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Pedidos",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(Icons.format_list_bulleted, color: Colors.white),
            ],
          ),
        ),

        Expanded(
          child: pedidosExibidos.isEmpty
              ? const Center(
                  child: Text(
                    "Você ainda não possui pedidos.",
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                )
              : ListView.builder(
                  itemCount: pedidosExibidos.length,
                  itemBuilder: (context, i) {
                    final pedido = pedidosExibidos[i];

                    List itens = pedido["itens"];
                    List qtd = pedido["quantidade"];

                    String resumo = "";

                    for (int i = 0; i < itens.length; i++) {
                      resumo += "${itens[i]} (${qtd[i]})";

                      if (i < itens.length - 1) {
                        resumo += ", ";
                      }
                    }

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      child: ListTile(
                        title: Text("Pedido ${pedido["idPedido"]}"),

                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Cliente: ${pedido["cliente"]}"),
                            Text("Status: ${pedido["status"]}"),
                            Text(resumo),
                          ],
                        ),

                        trailing: Text(
                          "R\$ ${pedido["total"].toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

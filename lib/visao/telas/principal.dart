import 'package:flutter/material.dart';
import 'package:trailer_dm/modelo/listProduto.dart';
import 'package:trailer_dm/visao/util/layout.dart';
import 'package:trailer_dm/controle/LocalStorageService.dart';

class Principal extends StatelessWidget {
  const Principal({super.key});

  @override
  Widget build(BuildContext context) {
    return const Layout(currentIndex: 0, body: _Cardapio());
  }
}

class _Cardapio extends StatelessWidget {
  const _Cardapio();

  Future<void> _adicionarProduto(
    BuildContext context,
    LocalStorageService storage,
    Map produto,
  ) async {
    try {
      await storage.adicionarAoCarrinho(produto);
      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Adicionado ao carrinho!")),
        );
      }
    } catch (e) {
      if (context.mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final storage = LocalStorageService();

    return Column(
      children: [
        Container(
          color: const Color.fromARGB(255, 230, 154, 14),
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                'Lanches',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Porções',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Bebidas',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: produtos.length,
            itemBuilder: (context, i) {
              var produto = produtos[i];
              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: ListTile(
                  dense: true,
                  minVerticalPadding: 0,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 0,
                  ),
                  onLongPress: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text(
                            "Deseja adicionar ${produto["nome"]} ao carrinho?",
                          ),
                          actions: [
                            ElevatedButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("Cancelar"),
                            ),
                            ElevatedButton(
                              onPressed: () =>
                                  _adicionarProduto(context, storage, produto),
                              child: const Text("Adicionar"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  title: Text(
                    produto["nome"],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    produto["descricao"],
                    style: const TextStyle(fontSize: 11),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: SizedBox(
                    width: 80,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "R\$ ${produto["preco"].toStringAsFixed(2)}",
                          style: const TextStyle(fontSize: 15),
                        ),
                      ],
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

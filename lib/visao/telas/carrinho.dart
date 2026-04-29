import 'package:flutter/material.dart';
import 'package:trailer_dm/visao/listProduto.dart';
import 'package:trailer_dm/visao/telas/login.dart';

class Carrinho extends StatefulWidget {
  const Carrinho({super.key});

  @override
  State<Carrinho> createState() => _CarrinhoState();
}

class _CarrinhoState extends State<Carrinho> {
  Map<int, int> quantidades = {};

  int getQuantidade(int index) => quantidades[index] ?? 1;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: produtos.length,
            itemBuilder: (context, i) {
              var produto = produtos[i];
              int qtd = getQuantidade(i);

              return ListTile(
                title: Text(produto["nome"]),
                subtitle: Text(produto["descricao"]),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () {
                        setState(() {
                          if (qtd > 1) {
                            quantidades[i] = qtd - 1;
                          }
                        });
                      },
                    ),

                    Text(
                      "$qtd",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        setState(() {
                          quantidades[i] = qtd + 1;
                        });
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        InkWell(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const Login(title: "Login"),
              ),
            );
          },
          child: Container(
            width: double.infinity,
            color: const Color.fromARGB(255, 230, 154, 14),
            padding: const EdgeInsets.all(15),
            child: const Center(
              child: Text(
                "Finalizar Pedido",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

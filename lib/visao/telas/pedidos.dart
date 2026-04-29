import 'package:flutter/material.dart';
import 'package:trailer_dm/visao/listPedidos.dart';
import 'package:trailer_dm/visao/listProduto.dart';

class Pedidos extends StatefulWidget {
  const Pedidos({super.key});

  @override
  State<Pedidos> createState() => _PedidosState();
}

class _PedidosState extends State<Pedidos> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          color: Colors.orange,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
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
          child: ListView.builder(
            itemCount: pedidos.length,
            itemBuilder: (context, i) {
              var pedido = pedidos[i];
              List itens = pedido["itens"];
              List qtd = pedido["quantidade"];

              String resumo = "";

              for (int i = 0; i < itens.length; i++) {
                resumo += "${itens[i]} (${qtd[i]})";
                if (i < itens.length - 1) resumo += ", ";
              }
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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

                      color: Color.fromARGB(255, 0, 0, 0),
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

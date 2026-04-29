import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trailer_dm/visao/util/WidgetsUteis.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trailer_dm/visao/listProduto.dart';
import 'package:trailer_dm/visao/telas/carrinho.dart';
import 'package:trailer_dm/visao/telas/pedidos.dart';
import 'package:trailer_dm/visao/telas/login.dart';
import 'package:trailer_dm/visao/telas/perfil.dart';

class Principal extends StatefulWidget {
  const Principal({super.key});
  @override
  _PrincipalState createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {
  //construção da estrutura
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(),
      body: paginas[_currentIndex],
      bottomNavigationBar: _bottomNavigationBar(),
    );
  }

  /////////////////////////
  //variáveis
  int _currentIndex = 0;

  late final List<Widget> paginas = [
    _telas(),
    const Carrinho(),
    const Pedidos(),
    const Perfil(),
  ];
  //   new TelaDois(title: 'Segunda tela'),
  // new TelaTres(title: 'Terceira tela'),
  // ];

  @override
  void initState() {
    super.initState();
    _currentIndex = 0;
  }

  //////////////////////////
  //widgets
  //barra de títulos
  AppBar _appBar() {
    return AppBar(
      title: Row(
        children: [
          WidgetsUteis().espacoHorizontal5(),
          WidgetsUteis().espacoHorizontal5(),
          Text(
            Internacionalizacao.titulo,
            style: TextStyle(
              color: Color.fromARGB(255, 230, 154, 14),
              fontSize: 22,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
      backgroundColor: const Color.fromARGB(255, 4, 0, 36),
      actions: [
        IconButton(
          icon: Icon(Icons.exit_to_app),
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: Text("Sair"),
                  content: Text("Deseja realmente sair do aplicativo?"),
                  actions: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text("Cancelar"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        exit(0);
                      },
                      child: Text("Confirmar"),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget _telas() {
    return Column(
      children: [
        Container(
          color: const Color.fromARGB(255, 230, 154, 14),
          padding: const EdgeInsets.symmetric(vertical: 12),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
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
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("Cancelar"),
                            ),
                            ElevatedButton(
                              onPressed: () {},
                              child: Text("Adicionar"),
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

  //barra de menu
  BottomNavigationBar _bottomNavigationBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: _currentIndex,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
      },
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: Internacionalizacao.opt1,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart),
          label: Internacionalizacao.opt2,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.list),
          label: Internacionalizacao.opt3,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: Internacionalizacao.opt4,
        ),
      ],
    );
  }
}

class Internacionalizacao {
  static String opt1 = "Menu";
  static String opt2 = "Carrinho";
  static String opt3 = "Pedidos";
  static String opt4 = "Perfil";

  static String titulo = "Abeias Burguer";
}

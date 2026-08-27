import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trailer_dm/visao/util/layout.dart';
import 'package:trailer_dm/visao/telas/login.dart';
import 'package:trailer_dm/modelo/Usuario.dart';
import 'package:trailer_dm/controle/LocalStorageService.dart';
import 'package:trailer_dm/controle/AutorizacaoController.dart';

class Perfil extends StatefulWidget {
  const Perfil({super.key});

  @override
  State<Perfil> createState() => _PerfilState();
}

class _PerfilState extends State<Perfil> {
  final LocalStorageService _storage = LocalStorageService();
  final _nomeController = TextEditingController();
  final _emailController = TextEditingController();
  final _telefoneController = TextEditingController();
  Usuario? _usuario;

  @override
  void initState() {
    super.initState();
    _verificarLoginECarregar();
  }

  Future<void> _verificarLoginECarregar() async {
    final logado = await AutorizacaoController.verificaAutorizacaoOffline();

    if (!logado) {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Login()),
        );
      }
      return;
    }

    final usuario = await _storage.usuarioLogado();
    if (usuario != null) {
      setState(() {
        _usuario = usuario;
        _nomeController.text = usuario.nome;
        _emailController.text = usuario.email;
        _telefoneController.text = usuario.telefone;
      });
    }
  }

  Future<void> _salvarDados() async {
    if (_usuario == null) return;

    final atualizado = Usuario(
      usuario: _usuario!.usuario,
      senha: _usuario!.senha,
      nome: _nomeController.text,
      email: _emailController.text,
      telefone: _telefoneController.text,
    );

    await _storage.atualizarUsuario(atualizado);

    if (mounted) {
      setState(() => _usuario = atualizado);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Dados salvos!")));
    }
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designSize: const Size(360, 690));
    return Layout(currentIndex: 3, body: _conteudo());
  }

  Widget _conteudo() {
    if (_usuario == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: EdgeInsets.all(15.w),
      child: Column(
        children: [
          SizedBox(height: 10.h),
          CircleAvatar(
            radius: 40.r,
            backgroundColor: Colors.orange.shade100,
            child: Icon(Icons.person, size: 40.sp, color: Colors.orange),
          ),
          SizedBox(height: 10.h),
          Text(
            _usuario!.usuario,
            style: TextStyle(fontSize: 14.sp, color: Colors.black54),
          ),
          SizedBox(height: 20.h),
          TextField(
            controller: _nomeController,
            decoration: const InputDecoration(labelText: "Nome"),
          ),
          SizedBox(height: 10.h),
          TextField(
            controller: _emailController,
            decoration: const InputDecoration(labelText: "Email"),
          ),
          SizedBox(height: 10.h),
          TextField(
            controller: _telefoneController,
            decoration: const InputDecoration(labelText: "Telefone"),
          ),
          SizedBox(height: 25.h),
          SizedBox(
            width: double.infinity,
            height: 45.h,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              onPressed: _salvarDados,
              child: Text(
                "Salvar Dados",
                style: TextStyle(fontSize: 14.sp, color: Colors.white),
              ),
            ),
          ),
          SizedBox(height: 15.h),
          SizedBox(
            width: double.infinity,
            height: 45.h,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.red),
              ),
              onPressed: () async {
                await AutorizacaoController.desgravaAutorizacao();
                if (context.mounted) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const Login()),
                  );
                }
              },
              child: Text(
                "Sair da Conta",
                style: TextStyle(fontSize: 14.sp, color: Colors.red),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trailer_dm/modelo/Autorizacao.dart';
import 'package:trailer_dm/controle/AutorizacaoController.dart';
import 'package:trailer_dm/visao/util/layout.dart';
import 'package:trailer_dm/visao/telas/principal.dart';
import 'package:trailer_dm/visao/telas/cadastro.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  final _usuarioController = TextEditingController();
  final _senhaController = TextEditingController();

  @override
  void dispose() {
    _usuarioController.dispose();
    _senhaController.dispose();
    super.dispose();
  }

  Future<void> _entrar() async {
    if (!_formKey.currentState!.validate()) return;

    final auth = Autorizacao(
      usuario: _usuarioController.text,
      senha: _senhaController.text,
      tokenAutorizacao: '',
    );

    if (await AutorizacaoController.verificaAutorizacaoOnline(auth)) {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Principal()),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Usuário ou senha inválidos")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designSize: const Size(360, 690));
    return Layout(currentIndex: 3, body: _conteudo());
  }

  Widget _conteudo() {
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            SizedBox(height: 20.h),

            Text(
              "Abeias Burguer",
              style: TextStyle(
                fontSize: 26.sp,
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8.h),

            Text(
              "Faça já seu login",
              style: TextStyle(fontSize: 14.sp, color: Colors.grey),
            ),

            SizedBox(height: 35.h),

            TextFormField(
              controller: _usuarioController,
              decoration: const InputDecoration(
                hintText: "Usuário",
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) return 'Informe o usuário';
                return null;
              },
            ),

            SizedBox(height: 20.h),

            TextFormField(
              controller: _senhaController,
              obscureText: true,
              decoration: const InputDecoration(
                hintText: "Senha",
                prefixIcon: Icon(Icons.lock),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) return 'Informe a senha';
                if (value.length < 6)
                  return 'A senha deve ter pelo menos 6 caracteres';
                return null;
              },
            ),

            SizedBox(height: 35.h),

            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                onPressed: _entrar,
                child: Text("Entrar", style: TextStyle(fontSize: 16.sp)),
              ),
            ),

            SizedBox(height: 15.h),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Cadastro()),
                );
              },
              child: Text(
                "Não tem conta? Cadastre-se",
                style: TextStyle(fontSize: 13.sp, color: Colors.orange),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

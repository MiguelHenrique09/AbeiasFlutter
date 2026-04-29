import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trailer_dm/visao/telas/principal.dart';

bool entrar = true;

TextEditingController email = TextEditingController();
TextEditingController senha = TextEditingController();
TextEditingController novoEmail = TextEditingController();
TextEditingController novaSenha = TextEditingController();

class Login extends StatefulWidget {
  const Login({super.key, required this.title});
  final String title;

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  void abrirPrincipal() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Principal()),
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    ScreenUtil.init(context, designSize: const Size(360, 690));

    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.white,
          padding: EdgeInsets.all(20.w),

          child: Column(
            children: [
              SizedBox(height: 40.h),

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
                "o sabor que vicia",
                style: TextStyle(fontSize: 14.sp, color: Colors.grey),
              ),

              SizedBox(height: 35.h),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          entrar = true;
                        });
                      },
                      child: Text("Login", style: TextStyle(fontSize: 14.sp)),
                    ),
                  ),

                  SizedBox(width: 10.w),

                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          entrar = false;
                        });
                      },
                      child: Text(
                        "Cadastre-se",
                        style: TextStyle(fontSize: 14.sp),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 35.h),

              if (entrar) ...[
                TextField(
                  controller: email,
                  decoration: const InputDecoration(
                    hintText: "Email",
                    prefixIcon: Icon(Icons.email),
                  ),
                ),

                SizedBox(height: 20.h),

                TextField(
                  controller: senha,
                  obscureText: true,
                  decoration: const InputDecoration(
                    hintText: "Senha",
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),

                SizedBox(height: 35.h),

                SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                    onPressed: abrirPrincipal,
                    child: Text("Entrar", style: TextStyle(fontSize: 16.sp)),
                  ),
                ),
                SizedBox(height: 20.h),

                SizedBox(
                  width: double.infinity,
                  height: 45.h,
                  child: OutlinedButton(
                    onPressed: abrirPrincipal,
                    child: Text(
                      "Voltar para início",
                      style: TextStyle(fontSize: 14.sp),
                    ),
                  ),
                ),
              ] else ...[
                TextField(
                  controller: novoEmail,
                  decoration: const InputDecoration(
                    hintText: "Novo Email",
                    prefixIcon: Icon(Icons.email),
                  ),
                ),

                SizedBox(height: 20.h),

                TextField(
                  controller: novaSenha,
                  obscureText: true,
                  decoration: const InputDecoration(
                    hintText: "Nova Senha",
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),

                SizedBox(height: 35.h),

                SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                    onPressed: () {},
                    child: Text("Cadastrar", style: TextStyle(fontSize: 16.sp)),
                  ),
                ),
                SizedBox(height: 20.h),

                SizedBox(
                  width: double.infinity,
                  height: 45.h,
                  child: OutlinedButton(
                    onPressed: abrirPrincipal,
                    child: Text(
                      "Voltar para início",
                      style: TextStyle(fontSize: 14.sp),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

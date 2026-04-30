import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trailer_dm/visao/telas/perfil.dart';

TextEditingController email = TextEditingController();
TextEditingController senha = TextEditingController();

class Login extends StatefulWidget {
  const Login({super.key, required this.title});
  final String title;

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool logado = false;

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designSize: const Size(360, 690));

    if (logado) return const Perfil();

    return Container(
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
            "Faça já seu login",
            style: TextStyle(fontSize: 14.sp, color: Colors.grey),
          ),

          SizedBox(height: 35.h),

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
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              onPressed: () {
                setState(() {
                  logado = true;
                });
              },
              child: Text("Entrar", style: TextStyle(fontSize: 16.sp)),
            ),
          ),

          SizedBox(height: 20.h),

          SizedBox(
            width: double.infinity,
            height: 45.h,
            child: OutlinedButton(
              onPressed: () {
                setState(() {
                  logado = false;
                });
              },
              child: Text(
                "Voltar para início",
                style: TextStyle(fontSize: 14.sp),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
